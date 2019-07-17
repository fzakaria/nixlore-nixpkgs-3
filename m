From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: printing hplip: - hp-toolbox (HP Device Manager) broken, needs pkg depends
Date: Wed, 17 Jul 2019 12:00:45 +0000
Message-ID: <37857.c512223926@nixpkgs.nixlore.dev>
In-Reply-To: <37857@nixpkgs.nixlore.dev>
References: <37857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37857#issuecomment-512223926
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@codedmart  Hello there!
HP Toolbox is still broken:
```
$ hp-toolbox 

HP Linux Imaging and Printing System (ver. 3.19.1)
HP Device Manager ver. 15.0

Copyright (c) 2001-15 HP Development Company, LP
This software comes with ABSOLUTELY NO WARRANTY.
This is free software, and you are welcome to distribute it
under certain conditions. See COPYING file for more details.

error: No module named enum
```

However scanner works:
```
[userp@nix01:~]$ scanimage -L
device `hpaio:/net/Officejet_Pro_8600?ip=192.168.2.20' is a Hewlett-Packard Officejet_Pro_8600 all-in-one
```

These are relevant items from configuration.nix:
```
users.extraUsers.userp.extraGroups = 
[ "audio" "disk" "video" "wheel" "scanner" "lp" "networkmanager" "systemd-journal" ];
...
hardware.sane.enable = true;
hardware.sane.extraBackends = with pkgs; [ hplipWithPlugin ];
...
services.printing.enable = true;
services.printing.drivers = with pkgs; [ hplip ];  #user must be in "lp" group
...
networking.firewall.enable = false;
```

If simple-scan is able to detect scanner, then its connected and responding. Scanimage will fail if no proper module is installed, if user is not in "scanner" group, if firewall is blocking (I dont know correct port, solved by opening port or disabling it) or if printer is not pingable. You can ping your printer, it has custom printserver running (check by giving this in your web browser: 192.168.2.20).


I think you have added user to "scanner" group in configuration.nix, but your user is not in "scanner" group still, because if your users are immutable ("users.mutableUsers = true;" in configuration.nix) which is also default, then nix will not touch any existing users.

Possible solution:
Do "$ groups" when logged with your user login.

If there is no "scanner" group listed, then do: "$ usermod -a -G scanner _your_user_" 
where your_user is your user login.

Example for me:
```
[userp@nix01:~]$ groups
users wheel disk audio lp video networkmanager scanner systemd-journal
```
in above, _your_user_ = userp


Also, its strange that your printer uses same IP as me and same printer model... You need to use your printer IP and your printer model, which are listed by scan_image and IP is set in the printer itself (via touchscreen on printer).
