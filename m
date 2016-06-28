From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xboxdrv not working with kodi
Date: Tue, 28 Jun 2016 10:17:42 +0000
Message-ID: <16571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16571
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

xbox controller does not work

I have a dualboot system one with fedora and one with nixos, in fedora I can use my xboxcontroller to controll kodi, I cant get it to work in nixos.

out of the box with xpad it did not work in both linuxes, but I got it running in fedora with the alternative xboxdrv package.

I think I copied everything I had to do in fedora, x.0.log seems to look similar, but it does not work in kodi.

The service runs witouut problems, xboxdrv without --silent outputs input actions. Dont understand what I missed, I logged in as user and root, so it should be nothing rights-related.
### Steps to reproduce

put that in your configuration.nix:

```
   services.xserver.enable = true;
   services.xserver.desktopManager.kodi.enable = true; 
   systemd.services.xboxdrv = {
     wantedBy = [ "multi-user.target" ]; 
     after = [ "network.target" ];
     serviceConfig = {
       Type = "forking";
       User = "root";
       ExecStart = ''${pkgs.xboxdrv}/bin/xboxdrv --daemon --detach --pid-file /var/run/xboxdrv.pid --dbus disabled --silent --deadzone 4000 --deadzone-trigger 10% --mimic-xpad-wireless'';
     };
   };

  services.xserver.config = ''
   Section "InputClass"
        Identifier "joystick catchall"
        MatchIsJoystick "on"
        MatchDevicePath "/dev/input/event*"
    Driver "evdev"
        Option "StartKeysEnabled" "False"
        Option "StartMouseEnabled" "False"
   EndSection
  '';

  environment.systemPackages = with pkgs; [
    xboxdrv
  ];
  boot.blacklistedKernelModules = [ "xpad" ];

```

switch to it, or better reboot. login try out your xbox controller.
## Technical details
- System:16.03.885.15e7e6e (Emu) 
- Nix version: 1.11.2
- Nixpkgs version: 16.03.885.15e7e6e

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16571
