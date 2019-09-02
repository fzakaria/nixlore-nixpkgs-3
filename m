From: "sharuzzaman" <sharuzzaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cannot start libreoffice after installation
Date: Mon, 02 Sep 2019 10:57:50 +0000
Message-ID: <67933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67933
X-GitHub-Login: sharuzzaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After installing libreoffice with the command

nix-env -i libreoffice-6.3.0.4

I tried to start libreoffice with command below:

[sahmatra@sahmatra ~]$ libreoffice
javaldx failed!
Warning: failed to read path from javaldx

(soffice:19948): Gtk-WARNING **: 18:49:39.796: Locale not supported by C library.
	Using the fallback 'C' locale.
Gtk-Message: 18:49:39.828: Failed to load module "pk-gtk-module"
Gtk-Message: 18:49:39.829: Failed to load module "canberra-gtk-module"
Gtk-Message: 18:49:39.829: Failed to load module "pk-gtk-module"
Gtk-Message: 18:49:39.829: Failed to load module "canberra-gtk-module"
Fontconfig warning: "/etc/fonts/fonts.conf", line 5: unknown element "its:rules"
Fontconfig warning: "/etc/fonts/fonts.conf", line 6: unknown element "its:translateRule"
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'translate'
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'selector'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'xmlns:its'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'version'
Fontconfig warning: "/etc/fonts/fonts.conf", line 9: unknown element "description"
Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf
LibreOffice 6.3 - Fatal Error: The application cannot be started. 
User installation could not be completed. 

As you can see, it failed.

Environment is RHEL 8 desktop.

**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -i libreoffice-6.3.0.4
2. libreoffice
3. libreoffice failed to start

**Expected behavior**
libreoffice should start

**Screenshots**
Screenshot attached

![Screenshot from 2019-09-02 18-54-22](https://user-images.githubusercontent.com/7421941/64110009-85414c80-cdb3-11e9-8917-54be800f6712.png)


**Additional context**


**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

[sahmatra@sahmatra ~]$ nix run nixpkgs.nix-info -c nix-info -m
[3 copied (2.4 MiB), 0.5 MiB DL]
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0-80.7.2.el8_0.x86_64, Red Hat Enterprise Linux, 8.0 (Ootpa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(sahmatra): `"nixpkgs-19.09pre191265.c4adeddb5f8"`
 - nixpkgs: `/home/sahmatra/.nix-defexpr/channels/nixpkgs`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67933
