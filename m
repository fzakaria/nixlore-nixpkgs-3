From: "adz21c" <adz21c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam Controller unable to pair
Date: Sun, 31 Jan 2016 11:59:16 +0000
Message-ID: <10646.c177481666@nixpkgs.nixlore.dev>
In-Reply-To: <10646@nixpkgs.nixlore.dev>
References: <10646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10646#issuecomment-177481666
X-GitHub-Login: adz21c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$sudo udevadm monitor
monitor will print the received events for:
UDEV - the event which udev sends out after rule processing
KERNEL - the kernel uevent

KERNEL[612.302467] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1 (usb)
KERNEL[612.302674] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.0 (usb)
KERNEL[612.304198] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.0/0003:28DE:1142.0004 (hid)
KERNEL[612.304328] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.0/0003:28DE:1142.0004/input/input10 (input)
KERNEL[612.304347] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.0/0003:28DE:1142.0004/input/input10/event7 (input)                                                                                                                                                 
KERNEL[612.304434] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.0/0003:28DE:1142.0004/input/input10/mouse1 (input)                                                                                                                                                 
KERNEL[612.304569] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.0/0003:28DE:1142.0004/hidraw/hidraw3 (hidraw)                                                                                                                                                      
KERNEL[612.304582] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.1 (usb)                                                                                                                                                                                            
KERNEL[612.305322] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.1/0003:28DE:1142.0005 (hid)                                                                                                                                                                        
KERNEL[612.306453] add      /class/usbmisc (class)                                                                                                                                                                                                                             
KERNEL[612.306503] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.1/usbmisc/hiddev0 (usbmisc)                                                                                                                                                                        
KERNEL[612.306554] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.1/0003:28DE:1142.0005/hidraw/hidraw4 (hidraw)                                                                                                                                                      
KERNEL[612.306566] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.2 (usb)                                                                                                                                                                                            
UDEV  [612.306744] add      /class/usbmisc (class)                                                                                                                                                                                                                             
KERNEL[612.307438] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.2/0003:28DE:1142.0006 (hid)                                                                                                                                                                        
KERNEL[612.308624] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.2/usbmisc/hiddev1 (usbmisc)                                                                                                                                                                        
KERNEL[612.308709] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.2/0003:28DE:1142.0006/hidraw/hidraw5 (hidraw)                                                                                                                                                      
KERNEL[612.308720] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.3 (usb)                                                                                                                                                                                            
KERNEL[612.309504] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.3/0003:28DE:1142.0007 (hid)                                                                                                                                                                        
KERNEL[612.310714] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.3/usbmisc/hiddev2 (usbmisc)                                                                                                                                                                        
KERNEL[612.310764] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.3/0003:28DE:1142.0007/hidraw/hidraw6 (hidraw)                                                                                                                                                      
KERNEL[612.310791] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.4 (usb)                                                                                                                                                                                            
KERNEL[612.311657] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.4/0003:28DE:1142.0008 (hid)                                                                                                                                                                        
KERNEL[612.312777] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.4/usbmisc/hiddev3 (usbmisc)                                                                                                                                                                        
KERNEL[612.312805] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.4/0003:28DE:1142.0008/hidraw/hidraw7 (hidraw)                                                                                                                                                      
UDEV  [612.313078] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1 (usb)                                                                                                                                                                                                    
UDEV  [612.316263] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.0 (usb)                                                                                                                                                                                            
UDEV  [612.316276] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.1 (usb)                                                                                                                                                                                            
UDEV  [612.316321] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.3 (usb)                                                                                                                                                                                            
UDEV  [612.316348] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.2 (usb)                                                                                                                                                                                            
UDEV  [612.325683] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.1/usbmisc/hiddev0 (usbmisc)                                                                                                                                                                        
UDEV  [612.325699] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.4 (usb)                                                                                                                                                                                            
UDEV  [612.326130] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.4/usbmisc/hiddev3 (usbmisc)                                                                                                                                                                        
UDEV  [612.326141] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.1/0003:28DE:1142.0005 (hid)                                                                                                                                                                        
UDEV  [612.326219] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.0/0003:28DE:1142.0004 (hid)                                                                                                                                                                        
UDEV  [612.326363] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.4/0003:28DE:1142.0008 (hid)                                                                                                                                                                        
UDEV  [612.326579] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.0/0003:28DE:1142.0004/hidraw/hidraw3 (hidraw)                                                                                                                                                      
UDEV  [612.326613] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.1/0003:28DE:1142.0005/hidraw/hidraw4 (hidraw)                                                                                                                                                      
UDEV  [612.326649] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.4/0003:28DE:1142.0008/hidraw/hidraw7 (hidraw)                                                                                                                                                      
UDEV  [612.326708] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.3/usbmisc/hiddev2 (usbmisc)                                                                                                                                                                        
UDEV  [612.326773] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.2/usbmisc/hiddev1 (usbmisc)                                                                                                                                                                        
UDEV  [612.326814] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.2/0003:28DE:1142.0006 (hid)                                                                                                                                                                        
UDEV  [612.326974] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.2/0003:28DE:1142.0006/hidraw/hidraw5 (hidraw)                                                                                                                                                      
UDEV  [612.327134] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.0/0003:28DE:1142.0004/input/input10 (input)                                                                                                                                                        
UDEV  [612.327477] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.3/0003:28DE:1142.0007 (hid)                                                                                                                                                                        
UDEV  [612.327634] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.3/0003:28DE:1142.0007/hidraw/hidraw6 (hidraw)                                                                                                                                                      
UDEV  [612.328647] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.0/0003:28DE:1142.0004/input/input10/mouse1 (input)                                                                                                                                                 
UDEV  [612.328669] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.0/0003:28DE:1142.0004/input/input10/event7 (input)

$ ls -l /dev/bus/usb/003/002
crw-rw-r-- 1 root root 189, 257 Jan 31 11:43 002

$ sudo udevadm info /dev/bus/usb/003/002
P: /devices/pci0000:00/0000:00:14.0/usb3/3-1
N: bus/usb/003/002
E: BUSNUM=003
E: DEVNAME=/dev/bus/usb/003/002
E: DEVNUM=002
E: DEVPATH=/devices/pci0000:00/0000:00:14.0/usb3/3-1
E: DEVTYPE=usb_device
E: DRIVER=usb
E: ID_BUS=usb
E: ID_MODEL=Steam_Controller
E: ID_MODEL_ENC=Steam\x20Controller
E: ID_MODEL_ID=1142
E: ID_REVISION=0001
E: ID_SERIAL=Valve_Software_Steam_Controller
E: ID_USB_INTERFACES=:030101:030000:
E: ID_VENDOR=Valve_Software
E: ID_VENDOR_ENC=Valve\x20Software
E: ID_VENDOR_ID=28de
E: MAJOR=189
E: MINOR=257
E: PATH=/nix/store/j5js1wfqjm4snbzmjdzhy99rljnwkqkb-udev-path/bin:/nix/store/j5js1wfqjm4snbzmjdzhy99rljnwkqkb-udev-path/sbin
E: PRODUCT=28de/1142/1
E: SUBSYSTEM=usb
E: TYPE=0/0/0
E: USEC_INITIALIZED=612302475
```
