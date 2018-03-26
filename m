From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: printing hplip: - hp-toolbox (HP Device Manager) broken, needs pkg depends
Date: Mon, 26 Mar 2018 11:30:09 +0000
Message-ID: <37857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37857
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
if hplip is added to configuration.nix:
```
services.printing.enable = true;
services.printing.drivers = with pkgs; [ hplip ];
...
hardware.sane.enable = true;
hardware.sane.extraBackends = with pkgs; [ hplipWithPlugin ];
```

(not fixed, problem 4) hp-toolbox (HP Toolbox gui application) refuses to run, because it can't load dbus libraries.

(fixed p1) the drivers are added, however the toolbox refuses to run, because it requires sip.  
(fixed p2) printer and fax can be added via "hp-setup".  
(fixed p3) scanning fixed, user must be in "scanner" group.  

Archive version for report about problem 2:  
This is solution for the problem on OpenSuse: https://forums.opensuse.org/showthread.php/525171-Can-not-print-using-either-HP-printer-hooked-up-to-my-computer?s=390bfda07a55738d7b795bce37ba3fba&p=2825635#post2825635

Problem 2 was fixed with #37907

### Steps to reproduce
Problem 4, surfaced after problem 2 was fixed:  
```
$hp-toolbox
HP Linux Imaging and Printing System (ver. 3.17.11)
HP Device Manager ver. 15.0

Copyright (c) 2001-15 HP Development Company, LP
This software comes with ABSOLUTELY NO WARRANTY.
This is free software, and you are welcome to distribute it
under certain conditions. See COPYING file for more details.

error: Unable to load DBus libraries. Please check your installation and try again.
```
and it quits.

--- -- -- --
Historical version of problem 2 (hp-toolbox requires sip, fixed):  
```
$ hp-toolbox
HP Linux Imaging and Printing System (ver. 3.17.11)
HP Device Manager ver. 15.0

Copyright (c) 2001-15 HP Development Company, LP
This software comes with ABSOLUTELY NO WARRANTY.
This is free software, and you are welcome to distribute it
under certain conditions. See COPYING file for more details.

error: No module named sip
```

## Technical details
(updated, current)
- system: `"x86_64-linux"`
 - host os: `Linux 4.15.15, NixOS, 18.03.131807.489a14add9a (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03.131807.489a14add9a, nixos-master-18.09pre133640.ea145b68a01"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37857
