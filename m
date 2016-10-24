From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't buld ruby on darwin: cannot coerce a set to a string
Date: Mon, 24 Oct 2016 01:54:16 +0000
Message-ID: <19817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19817
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Seems to be that `ruby-version` is an attrset with a `__toString` property, and nix is unhappy with using that in string interpolation.

Not sure if this requires nix 0.11 (I'm on 0.10). I tried updating but:
- https://nixos.org/wiki/How_to_update_when_Nix_is_too_old_to_evaluate_Nixpkgs (links to 0.10, and doesn't seem to still exist)
- I tried https://hydra.nixos.org/build/42558630  (built a few hours ago), but the one-click URL is also gone: https://hydra.nixos.org/build/42558630/nix/pkg/nix-1.11.4-x86_64-darwin.nixpkg
### Steps to reproduce
```
$ nix-build --show-trace --no-out-link -A ruby '<nixpkgs>'
error: cannot coerce a set to a string, at /nix/store/hbkj5ajgwsp83vf2n9n6fzw3vxpahl6p-nixpkgs-17.03pre94051.cbec6a3/nixpkgs/pkgs/development/interpreters/ruby/default.nix:57:17
```
## Technical details
- System: OSX El Capitan (10.11.6)
- Nix version: 1.10
- Nixpkgs version: 17.03pre94051.cbec6a3

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19817
