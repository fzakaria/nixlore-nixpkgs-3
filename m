From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lxd 4.0.1: Unable to access `/usr/share/misc/usb.ids`
Date: Sun, 03 May 2020 14:01:52 +0000
Message-ID: <86650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86650
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I recognized a change where lxd accesses `/usr/share/misc/usb.ids` which is not available on NixOS that way.
see https://github.com/lxc/lxd/commit/d590fd4e5eae7f9b793db7fb2cdae71727ae6711

**To Reproduce**
Currently I cannot reproduce the problem. But I got some error message mentioning that lxc was unable to load that file.

**Notify maintainers**
@fpletz @wucke13

**Metadata**
```
 asbachb@nixos  ~/dev/src/nix/nixpkgs   lxd-usb.ids ●  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.03.1619.ab3adfe1c76 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1619.ab3adfe1c76, nixos-unstable-20.09pre223023.fce7562cf46"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86650
