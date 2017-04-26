From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [QUESTION] acpid handlers not working
Date: Wed, 26 Apr 2017 16:03:25 +0000
Message-ID: <25248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25248
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am attempting to declare some actions to take upon acpid events.  
For instance, I would like to launch a `rofi` menu when pressing the power button, or run `slock & systemctl suspend -i` when closing my laptop's lid.  

However, the declarations I've made in my configuration don't seem to operate as I'd expect.  
I can see the files written by the properties I'm defining (an action file and an event file), and they seem correct, yet when these events happen, it doesn't seem the actions are triggered.

### Steps to reproduce
Relevant portions of `configuration.nix` (two examples).  
1. Using `services.acpid.handlers.lidEventCommands`/`powerEventCommands`:
```
  # Slock & suspend on lid close
  # Power menu a la rofi on power button
  services.acpid = {
    lidEventCommands = "sudo -u cmacrae slock & systemctl suspend -i";
    powerEventCommands = ''
OPTIONS="Reboot\nKexec\nPower-off\nSuspend\nHibernate"
LAUNCHER="rofi -width 30 -dmenu -i -p rofi-power:"

option=`echo -e $OPTIONS | $LAUNCHER | awk '{print $1}' | tr -d '\r\n'`
case $option in
  Reboot)
    systemctl reboot
    ;;
  Kexec)
    systemctl kexec
    ;;
  Power-off)
    systemctl poweroff
    ;;
  Suspend)
    systemctl suspend
    ;;
  Hibernate)
    systemctl hibernate
    ;;
  Exit)
    eval $1
    ;;
  *)
    ;;
esac
'';
  };
```
2. Using `services.acpid.handlers.powerEvent`
```
  services.acpid.handlers = {
    powerEvent = {
      event = "button/power.*";
      action =
        ''
	  OPTIONS="Reboot\nKexec\nPower-off\nSuspend\nHibernate"
	  LAUNCHER="rofi -width 30 -dmenu -i -p rofi-power:"
	  
	  option=`echo -e $OPTIONS | $LAUNCHER | awk '{print $1}' | tr -d '\r\n'`
	  case $option in
	    Reboot)
              systemctl reboot
              ;;
	    Kexec)
	      systemctl kexec
	      ;;
      	    Power-off)
              systemctl poweroff
              ;;
      	    Suspend)
              systemctl suspend
              ;;
      	    Hibernate)
              systemctl hibernate
              ;;
            Exit)
              eval $1
	      ;;
      	    *)
            ;;
    	  esac
        '';
    };
    lidEvent = {
      event = "button/lid.*";
      action =
        ''
	  sudo -u cmacrae slock & systemctl suspend -i
	'';
    };
  };
```
### Debugging from shell (follow along)
```
macbook $ systemctl status acpid
● acpid.service - ACPI Daemon
   Loaded: loaded (/nix/store/j9ri99skqfb8xr42psqrnk7j34pmspsp-unit-acpid.service/acpid.service; enabled; vendor preset: enabled)
   Active: active (running) since Tue 2017-04-25 09:16:31 BST; 6h ago
 Main PID: 755 (acpid)
    Tasks: 1 (limit: 4915)
   Memory: 1.8M
      CPU: 2.264s
   CGroup: /system.slice/acpid.service
           └─755 acpid --confdir /nix/store/cdca2d9vg3d3gkgfsk5amp9gpblcsw6z-acpi-events

Apr 25 09:16:31 macbook acpid[755]: client connected from 820[0:0]
Apr 25 09:16:31 macbook acpid[755]: 1 client rule loaded
Apr 25 09:16:31 macbook acpid[755]: client connected from 820[0:0]
Apr 25 09:16:31 macbook acpid[755]: 1 client rule loaded
Apr 25 14:15:22 macbook acpid[755]: client 820[0:0] has disconnected
Apr 25 14:15:22 macbook acpid[755]: client 820[0:0] has disconnected
Apr 25 14:15:22 macbook acpid[755]: client connected from 15964[0:0]
Apr 25 14:15:22 macbook acpid[755]: 1 client rule loaded
Apr 25 14:15:22 macbook acpid[755]: client connected from 15964[0:0]
Apr 25 14:15:22 macbook acpid[755]: 1 client rule loaded

macbook $ ls /nix/store/cdca2d9vg3d3gkgfsk5amp9gpblcsw6z-acpi-events
acEvent  lidEvent  powerEvent

macbook $ cat /nix/store/cdca2d9vg3d3gkgfsk5amp9gpblcsw6z-acpi-events/powerEvent
event=button/power.*
action=/nix/store/7mg1v8n52zl14cjlnz3j1gby0vc268sk-powerEvent.sh

macbook $ cat /nix/store/7mg1v8n52zl14cjlnz3j1gby0vc268sk-powerEvent.sh
#! /nix/store/fi3mbd2ml4pbgzyasrlnp0wyy6qi48fh-bash-4.4-p5/bin/sh
OPTIONS="Reboot\nKexec\nPower-off\nSuspend\nHibernate"
LAUNCHER="rofi -width 30 -dmenu -i -p rofi-power:"

option=`echo -e $OPTIONS | $LAUNCHER | awk '{print $1}' | tr -d '\r\n'`
case $option in
  Reboot)
    systemctl reboot
    ;;
  Kexec)
    systemctl kexec
    ;;
  Power-off)
    systemctl poweroff
    ;;
  Suspend)
    systemctl suspend
    ;;
  Hibernate)
    systemctl hibernate
    ;;
  Exit)
    eval $1
    ;;
  *)
    ;;
esac
```
### Results
When pressing the power button on my system, nothing happens.  
If I manually execute the above script, it works as expected.  
Watching `journalctl -f`, I can see the power button presses happening.

### Other notes
I have the power button set to `ignore` in `logind`, so it doesn't intercept any presses (and shut my system down).

## Technical details

* System: NixOS - `17.03.1033.99dfb6dce3 (Gorilla)`
* Nix version: `nix-env (Nix) 1.11.8`
* Nixpkgs version: `17.03.1033.99dfb6dce3`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25248
