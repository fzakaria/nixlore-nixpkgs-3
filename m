From: "ixxie" <ixxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Right-click button performs left-click action
Date: Sun, 29 Apr 2018 12:39:52 +0000
Message-ID: <39675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39675
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Hardware**: Dell XPS 9350

**Channel**: Unstable 18.09pre (the problem does *not* occur in 18.03pre)

**Symptoms** occur on the trackpad but not on an external mouse:

1. The right-click button performs a left-click action
2. Clicking both the left and right buttons simultaneously performs a right-click action

**Configuration** options which may be relevant:
```
 hardware.enableAllFirmware = true;

 services.xserver.libinput = 
 {
   enable = true;
   buttonMapping = "1 2 3 4 5 6 7 8 9";
 };
    
 boot.blacklistedKernelModules = [  "psmouse" ];   # for psmouse error
```

**Stuff tried** includes:

1. BIOS Firmware Update

2. Fiddling with `libinput`, trying various permutations of the following options:
```
 services.xserver.libinput = 
 {
   enable = true;
   middleEmulation = false;
   buttonMapping = "1 3 2 4 5 6 7 8 9";
   additionalOptions =
   ''
     Option "ClickPad" "true"
     Option "EmulateMidButtonTime" "0"
   '';
 };
```
The last one being recommended [here](https://askubuntu.com/questions/608843/dell-xps-13-cannot-right-click).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39675
