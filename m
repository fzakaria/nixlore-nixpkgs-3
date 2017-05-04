From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kodi dont react to xbox controller after update to 17.03
Date: Thu, 04 May 2017 01:36:20 +0000
Message-ID: <25490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25490
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a htpc with nixos 16.10 installed and a wireless xbox controller connected to a usb receiver. Which works fine in 16.09 but if I upgrade to 17.03 it stopps working.

### Steps to reproduce

related settings:
```
  services.xserver.desktopManager.kodi.enable = true; 
  services.xserver.displayManager.slim = {
    defaultUser = "...";
    autoLogin = true;
  };
  boot.blacklistedKernelModules = [ "xpad" ];

  systemd.services.xboxdrv = {
    wantedBy = [ "multi-user.target" ]; 
    after = [ "network.target" ];
    serviceConfig = {   
      Type = "forking";
      User = "root";
      ExecStart = "${pkgs.xboxdrv}/bin/xboxdrv --daemon --detach --pid-file /var/run/xboxdrv.pid --dbus disabled --silent --detach-kernel-driver --deadzone 4000 --deadzone-trigger 10% --mimic-xpad-wireless";
    };
  };

  services.xserver.config = ''
   Section "InputClass"
        Identifier "joystick catchall"
          MatchIsJoystick "on"
       	  MatchDevicePath "/dev/input/event*"
      	  # MatchDevicePath "/dev/input/js*"
          #Driver "joystick"
  	Driver "evdev"
          Option "StartKeysEnabled" "False"
          Option "StartMouseEnabled" "False"
        # Option "MapAxis1" "deadzone=4000"
        # Option "MapAxis2" "deadzone=4000"
   EndSection
  '';
```


Build it.... test your xbox wireless controller

## Technical details

I tried to comment out all in case the standard xpad driver can handle the wireless controller. I looked into the new input settings Interfaces inside kodi but it was grayed out always.

If I activate mouse support in kodi, I can use one analog stick as mouse.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25490
