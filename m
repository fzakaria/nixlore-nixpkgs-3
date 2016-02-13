From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-firmware-nonfree does not contain the ipw2200-firmware
Date: Sat, 13 Feb 2016 19:38:48 +0000
Message-ID: <12980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12980
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to `networking.enableIntel2200BGFirmware = true;` in order to make my Intel 2200BG work. However that does not work:
```
[  747.881937] libipw: 802.11 data/management/control stack, git-1.1.13
[  747.881940] libipw: Copyright (C) 2004-2005 Intel Corporation <jketreno@linux.intel.com>
[  747.886899] ipw2200: Intel(R) PRO/Wireless 2200/2915 Network Driver, 1.2.2km
[  747.886905] ipw2200: Copyright(c) 2003-2006 Intel Corporation
[  747.887316] ipw2200: Detected Intel PRO/Wireless 2200BG Network Connection
[  747.887400] ipw2200 0000:04:02.0: Direct firmware load for ipw2200-bss.fw failed with error -2
[  747.887405] ipw2200: ipw2200-bss.fw request_firmware failed: Reason -2
[  747.887408] ipw2200: Unable to load firmware: -2
[  747.887507] ipw2200: probe of 0000:04:02.0 failed with error -5
```
So this means that the file `ipw2200-bss.fw` is missing. However `enableIntel2200BGFirmware` just sets `hardware.enableAllFirmware` to true which just adds the package `firmware-linux-nonfree` to `hardware.firmware`. However this package is not containing the file in question.

My first theory was that the firmware-package was too old but this code did not fix it:
```
  hardware.firmware = let myfirmware = pkgs.firmwareLinuxNonfree.overrideDerivation
     (old: {
       name = "myfirmware";
       src = pkgs.fetchFromGitHub {
         owner = "wkennington";
         repo = "linux-firmware";
         rev = "2016-01-26";
         sha256="07hv4kgbsxndhm1va6k6scy083886aap3naq1l4jdz7dnph4ir02";
       };
     }); in [ myfirmware ];
```
Am I missing something or is this a bug? If the latter is true, a equivalent of [firmware-ipw2x00](https://packages.debian.org/sid/firmware-ipw2x00) should be added.

`lspci` shows that I have a working card and I could connect to the network using an archlinux live system.
```
[…]
04:02.0 Network controller: Intel Corporation PRO/Wireless 2200BG [Calexico2] Network Connection (rev 05)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12980
