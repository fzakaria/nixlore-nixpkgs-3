From: "erlandsona" <erlandsona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Trying to figure out lm-sensors
Date: Mon, 26 Sep 2016 23:41:03 +0000
Message-ID: <18991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18991
X-GitHub-Login: erlandsona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to get lm_sensors to work as the fans won't stop blowing at what seems like full speed or 80 - 90% full speed.
### Steps to reproduce

I ran `sudo sensors-detect` with the defaults - it took me through the scanning steps and finished with.

```
Now follows a summar of the probes I have just done.

Driver `coretemp':
  * Chip `Intel digital thermal sensor' (confidence: 9)

Do you want to generate /etc/sysconfig/lm_sensors? (yes/NO):
To load everything that is needed, add this to one of the system
initialization scripts (e.g. /etc/rc.d/rc.local):

#--- cut here ---
# Chip Drivers
modprobe coretemp
/usr/local/bin/sensors -s
#--- cut here ---

You really should try these commands right now to make sure everything
is working properly. Monitoring programs won't work until the needed
modules are loaded.

Unloading i2c-dev... OK
Unloading cpuid... OK

$
```

In which it said I needed to add something to my kernel modules but I'm not really sure what that means or how to do that.

Then `sudo pwmconfig` but it gave me There are no pwm-capable sensor modules installed.

I did some digging and realized I need to set these things up in my configuration.nix file. Not really sure what to put in there though.

I'm still relatively new to Nixos but I'm proud to say I got it installed and working on my machine so much faster than I got Arch linux running on my Mac Book Pro thanks to the nixos-install process which made it all relatively trivial. Now I just need to iron out the kinks and get musnix working!
## Technical details
- System: Acer Predator G9-792-74YC
  - NixOS: 16.03.1299.a8e0739 (Emu)
- Nix version: 1.11.2
- Nixpkgs version: 16.03.1299.a8e0739 (Emu)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18991
