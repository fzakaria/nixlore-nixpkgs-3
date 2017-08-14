From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Blueman applet does not start (incomplete python path)
Date: Mon, 14 Aug 2017 12:48:30 +0000
Message-ID: <28260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28260
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When starting blueman applet, the command fails with `ImportError: No module named blueman.Constants` (see below). The issue can be fixed by exporting first `PYTHONPATH=${blueman}/lib/python2.7/site-packages` before invoking blueman-applet

The applet file is so much wrapped that it is nearly impossible to understand what happens here.
```
Here are all the redrections to reach blueman-applets
/nix/store/...-blueman-2.0.4/bin/blueman-applet
/nix/store/...-blueman-2.0.4/bin/.blueman-applet-wrapped_
/nix/store/...-blueman-2.0.4/bin/.blueman-applet-wrapped
/nix/store/...-blueman-2.0.4/bin/..blueman-applet-wrapped-wrapped
```
### Steps to reproduce

install blueman-applet, and try to run ${blueman-applet}/bin/blueman-applet

## Technical details

* System: 17.09pre111460.b636a98efb (custom branch, based on d4ef5ac0e962bd6604dda38617c4b98c77a62949)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: 17.09pre111460.b636a98efb (as above)
* Sandboxing enabled: yes

The complete error :
```
$ blueman-applet 
Traceback (most recent call last):
  File "/nix/store/njz24q9j9xkhs3m97i8ja6zipzq6214x-blueman-2.0.4/bin/..blueman-applet-wrapped-wrapped", line 15, in <module>
    from blueman.Constants import *
ImportError: No module named blueman.Constants
```
/cc @abbradar as maintainer of blueman.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28260
