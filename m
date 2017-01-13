From: "dbeecham" <dbeecham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-tweak-tool-3.22 does not start; confused dependencies.
Date: Fri, 13 Jan 2017 09:54:47 +0000
Message-ID: <21851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21851
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
> gnome-tweak-tool
Traceback (most recent call last):
  File "/nix/store/7a9v4hcky68cq3v02hd4fgyi66pyjlfd-gnome-tweak-tool-3.22.0/bin/.gnome-tweak-tool-wrapped", line 26, in <module>
    import gtweak
ImportError: No module named 'gtweak'

The gnome-tweak-tool script has this line:
PYTHONPATH=/nix/store/7a9v4hcky68cq3v02hd4fgyi66pyjlfd-gnome-tweak-tool-3.22.0/lib/**python2.7**/site-packages:<other python 3 packages>
and then it executes `.gnome-tweak-tool.wrapped` which uses python 3.
The library 'gtweak' is in gnome-tweak-tool/lib/python3.5/site-packages.

Not sure what is happening here; I think all of the paths should be python2? If I change gnome-tweak-tool/default.nix to use python3, the library loads, but crashes since the code is indeed not python3 (incorrect print statement). I see no python3 reference that I could change.

The same issue exists in the latest git of nixpkgs (using nix-build $NIXPKGS -A gnome3.gnome-tweak-tool).

### Steps to reproduce
I guess just install gnome-tweak-tool-3.22.0.

## Technical details

* System:
Running nixos on nixos-unstable;
> nixos-version
17.03pre98682.f673243 (Gorilla)

* Nix version: (run `nix-env --version`)
> nix-env --version
nix-env (Nix) 1.11.5

* Nixpkgs version:
> nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03pre98682.f673243"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21851
