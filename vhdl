Arduino LED BLINKInG

int LEDpin = 13;  
int delayT = 1000; 
void setup() {
pinMode(LEDpin, OUTPUT);
}
void loop() {
digitalWrite(LEDpin, HIGH);
delay(delayT);
digitalWrite(LEDpin, LOW);
delay(delayT);
}



Rpi LED BLINKING

  import RPi.GPIO as GPIO                         # Import Raspberry Pi GPIO library
 import time                            # Import the sleep function 

LEDpin = 4                                                   # LED GPIO Pin

GPIO.setmode(GPIO.BCM)                       # Use GPIO pin number
GPIO.setup(LEDpin, GPIO.OUT)                # GPIO pin as output pin
GPIO.setwarnings(False)                           # Ignore warnings in our case

while True:                                                    # Endless Loop
    GPIO.output(LEDpin, GPIO.HIGH)         # Turn on
    print(LED on)                                             # Prints state to console
    time.sleep(1)                                                      # Pause 1 second
    GPIO.output(LEDpin, GPIO.LOW)          # Turn off
    print(LED off)                                            # Prints state to console
    time.sleep(1)


   Arduino Ultrasonic sensor

   const int trigPin = 6;
const int echoPin = 7;
long duration;
int distance;

void setup() {
  pinMode (trigPin, OUTPUT);
  pinMode (echoPin, INPUT);
  Serial.begin (9600);
  }

void loop() {
digitalWrite (trigPin, LOW);
delayMicroseconds(2);
digitalWrite (trigPin, HIGH);
delayMicroseconds(10);

duration = pulseIn (echoPin, HIGH);
distance = duration*0.034/2;
Serial.print ("distance:");
Serial.println(distance);

}



RPi Ultrasonic sensor

  import RPi.GPIO as GPIO #library for Raspberry Pi GPIOs
import time #library to use sleep function
 
#GPIO Mode (BOARD / BCM)
GPIO.setmode(GPIO.BCM)
 
#set GPIO Pins
TRIGGER = 19  # board pin as trigger
ECHO = 20     # board pin as echo
 
GPIO.setup(TRIGGER, GPIO.OUT)
GPIO.setup(ECHO, GPIO.IN)

 def distance():
        GPIO.output(TRIGGER, True)
         time.sleep(0.00001)
    GPIO.output(TRIGGER, False)
     StartTime = time.time()
    StopTime = time.time()
         while GPIO.input(ECHO) == 0:
        StartTime = time.time()
         while GPIO.input(ECHO) == 1:
        StopTime = time.time()
 
        TimeElapsed = StopTime - StartTime
        distance = (TimeElapsed * 34300) / 2
     return distance
if __name__ == '__main__':
    try:
        while True:
            dist = distance()#we accept the value in a variable dist
            print ("Measured Distance = %.1f cm" % dist) #display dist
            time.sleep(2)
     except KeyboardInterrupt:
        print("Measurement stopped by User")
        GPIO.cleanup()#finally GPIO cleanup to flush all the buffers of the GPIOs used in this code



          Arduino IR Sensor

          int irsensor= 2;
int buz = 8;
void setup() {
  Serial.begin(9600);
  pinMode(irsensor, INPUT);
   pinMode(buz, OUTPUT);
}
void loop() {
  int sensorStatus= digitalRead (irsensor);
  if(sensorStatus==1)
  {
    digitalWrite(buz, HIGH);
    Serial.println("object detected");
  }
  else
  {
    digitalWrite(buz, LOW);
    Serial.println(" no object");
  }
   delay(5);                        
}


RPi IR Sensor

  import RPi.GPIO as GPIO
import time


IRsensor = 16
buzzer = 18


GPIO.setmode(GPIO.BOARD)
GPIO.setup(IRsensor,GPIO.IN)
GPIO.setup(buzzer,GPIO.OUT)

GPIO.output(buzzer,False)
try: 
   while True:
      if GPIO.input(IRsensor):
          GPIO.output(buzzer,True)
          print "Object Detected"
          while GPIO.input(IRsensor):
              time.sleep(0.2)
      else:
          GPIO.output(buzzer,False)
          print "No Object"
except KeyboardInterrupt:
    GPIO.cleanup()


      Arduino DC MOTOR

      int DCMotorpin = 13;  
int delayT = 1000; 
void setup() {
// put your setup code here, to run once: pinMode(DCMotorpin, OUTPUT);
}
void loop() {
// put your main code here, to run repeatedly:
digitalWrite(DCMotorpin, HIGH);
 delay(delayT); 
digitalWrite(DCMotorpin, LOW); 
delay(delayT);
}



RPi DC MOTOR

  import RPi.GPIO as GPIO                         # Import Raspberry Pi GPIO library
 import time                            # Import the sleep function 

DCmoterpin = 4                                                   # DCMOTOR GPIO Pin

GPIO.setmode(GPIO.BCM)                      # Use GPIO pin number
GPIO.setup(DCmoterRpin, GPIO.OUT)                # GPIO pin as output pin
GPIO.setwarnings(False)                           # Ignore warnings in our case

while True:                                                    # Endless Loop
    GPIO.output(DCmotorpin, GPIO.HIGH)         # Turn on
    print(DCmotor ON)                                             # Prints state to console
    time.sleep(1)                                                      # Pause 1 second
    GPIO.output(DCmotorpin, GPIO.LOW)          # Turn off
    print(DCmotor OFF)                                           # Prints state to console
    time.sleep(1)



   BLUETOOTH
#include<SoftwareSerial.h>
   SoftwareSerial mySerial(10, 11); // RX, TX void setup() {
// Open serial communications and wait for port to open: Serial.begin(9600);
while (!Serial) {
; // wait for serial port to connect. Needed for native USB port only

}
Serial.println("Goodnight moon!");

// set the data rate for the SoftwareSerial port mySerial.begin(9600); mySerial.println("Hello, world?");
}
void loop() { // run over and over if (mySerial.available()) { Serial.write(mySerial.read());
}
if (Serial.available()) { mySerial.write(Serial.read());
}
}

Arduino PIR Sensor


  const int led = 9; // Led positive terminal to the digital pin 9. 
const int sensor = 5; //signal pin of sensor to digital pin 5. 
const int state = LOW; 
const int val = 0; 
void setup() {   // Void setup is ran only once after each powerup or reset of the Arduino board. 
pinMode(led, OUTPUT);  // Led is determined as an output here. 
pinMode(sensor, INPUT);  // PIR motion sensor is determined is an input here. 
Serial.begin(9600); 
} 
void loop(){ // Void loop is ran over and over and consists of the main program. 
val = digitalRead(sensor); 
if (val == HIGH) { 
digitalWrite(led, HIGH); 
delay(500); // Delay of led is 500 
if (state == LOW) { 
Serial.println(" Motion detected"); 
state = HIGH; 
} 
} 
else { 
digitalWrite(led, LOW); 
delay(500); 
if (state == HIGH){ 
Serial.println("The action/ motion has stopped"); 
state = LOW; 
} 
} 
} 


RPi PIR Sensor

  import RPi.GPIO as GPIO #GPIO library
import time #library for sleep

#set mode as BCM
GPIO.setmode(GPIO.BCM)

#set pins
PIR = 21
BUZ = 22

#setup pins at output
GPIO.setup(PIR, GPIO.IN)
GPIO.setup(BUZ, GPIO.OUT)


if __name__ =='__main__':
    try:
        while True:
            PIR_State = GPIO.input(PIR)
            if (PIR_State == True):
                print ("Motion Detected")
                GPIO.output (BUZ, GPIO.HIGH)
                time.sleep(0.5)
                GPIO.output (BUZ, GPIO.LOW)
                time.sleep(1)
            
            else:
                print ("No Motion")
                
    except KeyboardInterrupt:
        GPIO.cleanup()



          






