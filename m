From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hplipWithPlugin: various commands broken by .py wrapping
Date: Fri, 24 Mar 2017 01:06:00 +0000
Message-ID: <24263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24263
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, various .py files in hplip appear to be wrapped in bash startup wrappers as though they were standalone binaries.  For example, `${hplipWithPlugin}/share/hplip/hpssd.py}` contains the following:
```sh
#! /nix/store/86blj9iqyxwmdgkn3dyrpib1gkbmz91v-bash-4.4-p5/bin/bash -e
export PATH=/nix/store/d939y5gldj6fs3k366pni3f9l104nh8x-python-2.7.13/bin:/nix/store/iffniazmkqf32546bk65877rxgh3p9jh-python2.7-hplip-3.16.5/bin:/nix/store/ml7b9bnzr8g1wj85f76szy95wh5ln3jx-expat-2.2.0-dev/bin:/nix/store/4isj683cw90w3dx3rfx9z4rqs462ga15-dbus-1.10.16-lib/bin:/nix/store/594h2zrinydqs6dl41pnfzsnak075pa8-dbus-1.10.16/bin:/nix/store/3b2dbbfaqvdvivmr9n8jjq43wqb05c9m-python2.7-Pillow-3.4.2/bin:/nix/store/v3w03f57ws8sqbh4nynf6v2l5r77ky6x-python2.7-setuptools-30.2.0/bin:/nix/store/77l777x243yqsfqlrgf4avj8hi3bjig8-python2.7-pygobject-2.28.6/bin:/nix/store/28xqb140djy6xnasyr3m7vskj2w50w5p-usbutils-008/bin:/nix/store/7af16bh6jyi0h90cldm0xj1qi2zywabs-python2.7-PyQt-x11-gpl-4.11.3/bin:/nix/store/mnc5am0bqldvs6nydvaindlpny1pb31g-python2.7-sip-4.18.1/bin${PATH:+:}$PATH
exec -a "$0" /nix/store/iffniazmkqf32546bk65877rxgh3p9jh-python2.7-hplip-3.16.5/share/hplip/.hpssd.py-wrapped "${extraFlagsArray[@]}" "$@"

```
`hpdio.py` and probably other files are similarly munged.  The net effect is that some of the hplip utilities don't work:
```
$ /etc/cups/path/bin/hp-info

HP Linux Imaging and Printing System (ver. 3.16.5)
Device Information Utility ver. 5.2

Copyright (c) 2001-15 HP Development Company, LP
This software comes with ABSOLUTELY NO WARRANTY.
This is free software, and you are welcome to distribute it
under certain conditions. See COPYING file for more details.


HP Linux Imaging and Printing System (ver. 3.16.5)
System Tray Status Service ver. 2.0

Copyright (c) 2001-15 HP Development Company, LP
This software comes with ABSOLUTELY NO WARRANTY.
This is free software, and you are welcome to distribute it
under certain conditions. See COPYING file for more details.

Traceback (most recent call last):
Traceback (most recent call last):
  File "/nix/store/iffniazmkqf32546bk65877rxgh3p9jh-python2.7-hplip-3.16.5/share/hplip/.systray.py-wrapped", line 139, in <module>
  File "/nix/store/iffniazmkqf32546bk65877rxgh3p9jh-python2.7-hplip-3.16.5/share/hplip/.systray.py-wrapped", line 146, in <module>
    import hpssd
    import hpdio
  File "  File "/nix/store/iffniazmkqf32546bk65877rxgh3p9jh-python2.7-hplip-3.16.5/share/hplip/hpdio.py/nix/store/iffniazmkqf32546bk65877rxgh3p9jh-python2.7-hplip-3.16.5/share/hplip/hpssd.py", line ", line 22

        export PATH=/nix/store/d939y5gldj6fs3k366pni3f9l104nh8x-python-2.7.13/bin:/nix/store/iffniazmkqf32546bk65877rxgh3p9jh-python2.7-hplip-3.16.5/bin:/nix/store/ml7b9bnzr8g1wj85f76szy95wh5ln3jx-expat-2.2.0-dev/bin:/nix/store/4isj683cw90w3dx3rfx9z4rqs462ga15-dbus-1.10.16-lib/bin:/nix/store/594h2zrinydqs6dl41pnfzsnak075pa8-dbus-1.10.16/bin:/nix/store/3b2dbbfaqvdvivmr9n8jjq43wqb05c9m-python2.7-Pillow-3.4.2/bin:/nix/store/v3w03f57ws8sqbh4nynf6v2l5r77ky6x-python2.7-setuptools-30.2.0/bin:/nix/store/77l777x243yqsfqlrgf4avj8hi3bjig8-python2.7-pygobject-2.28.6/bin:/nix/store/28xqb140djy6xnasyr3m7vskj2w50w5p-usbutils-008/bin:/nix/store/7af16bh6jyi0h90cldm0xj1qi2zywabs-python2.7-PyQt-x11-gpl-4.11.3/bin:/nix/store/mnc5am0bqldvs6nydvaindlpny1pb31g-python2.7-sip-4.18.1/bin${PATH:+:}$PATH
export PATH=/nix/store/d939y5gldj6fs3k366pni3f9l104nh8x-python-2.7.13/bin:/nix/store/iffniazmkqf32546bk65877rxgh3p9jh-python2.7-hplip-3.16.5/bin:/nix/store/ml7b9bnzr8g1wj85f76szy95wh5ln3jx-expat-2.2.0-dev/bin:/nix/store/4isj683cw90w3dx3rfx9z4rqs462ga15-dbus-1.10.16-lib/bin:/nix/store/594h2zrinydqs6dl41pnfzsnak075pa8-dbus-1.10.16/bin:/nix/store/3b2dbbfaqvdvivmr9n8jjq43wqb05c9m-python2.7-Pillow-3.4.2/bin:/nix/store/v3w03f57ws8sqbh4nynf6v2l5r77ky6x-python2.7-setuptools-30.2.0/bin:/nix/store/77l777x243yqsfqlrgf4avj8hi3bjig8-python2.7-pygobject-2.28.6/bin:/nix/store/28xqb140djy6xnasyr3m7vskj2w50w5p-usbutils-008/bin:/nix/store/7af16bh6jyi0h90cldm0xj1qi2zywabs-python2.7-PyQt-x11-gpl-4.11.3/bin:/nix/store/mnc5am0bqldvs6nydvaindlpny1pb31g-python2.7-sip-4.18.1/bin${PATH:+:}$PATH
                            ^
^
SyntaxErrorSyntaxError: : invalid syntaxinvalid syntax


HP Linux Imaging and Printing System (ver. 3.16.5)
HPLIP upgrade latest version ver. 1.0

Copyright (c) 2001-15 HP Development Company, LP
This software comes with ABSOLUTELY NO WARRANTY.
This is free software, and you are welcome to distribute it
under certain conditions. See COPYING file for more details.

sh: lsb_release: command not found
warning:  distro is not found in AUTH_TYPES
warning: Unable to connect to dbus. Is hp-systray running?
```
### Steps to reproduce
In configuration.nix on nixos-17.03:
```nix
{
  services.printing.enable = true;
  services.printing.drivers = [ pkgs.hplipWithPluign ];
}
```
Run `/etc/cups/path/bin/hp-info`.

## Technical details

* System: NixOS 17.03 at c458d7cf94ebe181665511a7daaa3cb337a04bc4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24263
