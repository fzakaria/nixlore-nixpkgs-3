From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `bluetooth` command in tlp package fails due to wrapper?
Date: Sun, 22 May 2016 21:03:17 +0000
Message-ID: <15631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15631
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Can't run `bluetooth` script
### Steps to reproduce
```
$ which bluetooth
/run/current-system/sw/bin/bluetooth -> /nix/store/jp40nqmh11x5cfyhwn8yah1ygsl49q67-tlp-0.8/bin/bluetooth

$ bluetooth on
Error: unknown device type ".bluetooth-wrapped".
```
This seems weird:

bluetooth:
```
 exec -a "$0" /nix/store/jp<snip>67-tlp-0.8/bin/.bluetooth-wrapped "${extraFlagsArray[@]}" "$@"
```
/nix/store/jp<snip>67-tlp-0.8/bin/.bluetooth-wrapped
```
<snip>
self=${0##*/}

case $self in
    bluetooth|wifi|wwan)
    <snip>
    *)
        echo "Error: unknown device type \"$self\"." 1>&2
        exit 1
        ;;
<snip>
```
It's as if `exec -a` doesn't work.. ? (EDIT: seems like this is expected - see comments below)

Refs:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/tlp/default.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh
## Technical details
- System: NixOS: 16.03.802.01f5711 (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.03.802.01f5711"

@abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15631
