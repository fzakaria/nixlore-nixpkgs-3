From: "listx" <listx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hp-setup does not work (GPG command not found)
Date: Sun, 04 Dec 2016 07:58:57 +0000
Message-ID: <20892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20892
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Please see https://github.com/NixOS/nixpkgs/issues/20438#issuecomment-264687157

Running `hp-setup` requires downloading a HP plugin, which fails because it cannot find GPG. In an attempt to bring GPG into scope, I tried installing GPG 1.x with
```
 > nix-env -iA nixos.gnupg1orig
replacing old ‘gnupg-2.1.15’
installing ‘gnupg-1.4.21’
these paths will be fetched (1.07 MiB download, 5.49 MiB unpacked):
  /nix/store/1sxdxnv2vzrl3bxcfinq49iilbyzqvyn-gnupg-1.4.21
fetching path ‘/nix/store/1sxdxnv2vzrl3bxcfinq49iilbyzqvyn-gnupg-1.4.21’...

*** Downloading ‘https://cache.nixos.org/nar/17m9dwcf768y68vc6cvg5zfqbpkvpvzy0wwgmj5a40xvypncl3km.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/1sxdxnv2vzrl3bxcfinq49iilbyzqvyn-gnupg-1.4.21’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 1096k  100 1096k    0     0   539k      0  0:00:02  0:00:02 --:--:--  539k

building path(s) ‘/nix/store/ld5zbzmra2a787m6n31kvfl652pyh27m-user-environment’
created 15120 symlinks in user environment
```
but when I run `hp-plugin` it fails as follows when I choose the recommended option of making it automatically download the plugin from HP:
```
 > hp-plugin                    
   
HP Linux Imaging and Printing System (ver. 3.16.5)
Plugin Download and Install Utility ver. 2.1

Copyright (c) 2001-15 HP Development Company, LP
This software comes with ABSOLUTELY NO WARRANTY.
This is free software, and you are welcome to distribute it
under certain conditions. See COPYING file for more details.


HP Linux Imaging and Printing System (ver. 3.16.5)
Plugin Download and Install Utility ver. 2.1

Copyright (c) 2001-15 HP Development Company, LP
This software comes with ABSOLUTELY NO WARRANTY.
This is free software, and you are welcome to distribute it
under certain conditions. See COPYING file for more details.

Checking for network connection...                                                                                                                                                Downloading plug-in from: 
sh: lsb_release: command not found
warning:  distro is not found in AUTH_TYPES                                                                                                                                    Receiving digital keys: /home/l/.nix-profile/bin/gpg --homedir /home/l/.hplip/.gnupg --no-permission-warning --keyserver pgp.mit.edu --recv-keys 0x4ABA2F66DBD5A95894910E0673D770CDA59047B9                                                                                                                                                                             Creating directory plugin_tmp
Verifying archive integrity... All good.
Uncompressing HPLIP 3.16.5 Plugin Self Extracting Archive................................................
/home/l/.hplip/hplip-3.16.5-plugin.run: ./hplip-plugin-install: /bin/bash: bad interpreter: No such file or directory
error: Python gobject/dbus may be not installed                                                                                                                                   error: Plug-in install failed.

Done.

```
### Steps to reproduce

Run `hp-setup` with a HP printer that requires a plugin, such as the HP M125nw. AFAICS this runs `hp-plugin` where it runs into issues as described above.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

16.09.773.b8ede35 (Flounder)

* Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.4

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"16.09.773.b8ede35"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20892
