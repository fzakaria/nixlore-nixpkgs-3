From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-info "breaks" on missing NIX_PATH entries
Date: Fri, 24 Aug 2018 15:25:11 +0000
Message-ID: <45588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45588
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When some NIX_PATH entries are missing, nix's warnings are intermingled with nix-info's intended output.
```
$ nix-info
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:9
system: 0, multi-user?: no, version: nix-env (Nix) 2.0.4, warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:1
nixpkgs: 0
```


### Steps to reproduce
Run `nix-info` with nonexistent NIX_PATH entries.

There are also some other weird bits in there, for instance that it reports "multi-user?: no". This is a netbooted system. I'm not sure of the exact combination of factors necessary to reproduce this bit, but will do some digging.

### Workaround

`nix-info 2>/dev/null`. This results in `system: 0, multi-user?: no, version: nix-env (Nix) 2.0.4, nixpkgs: 0`

## Technical details

A bit difficult in this case ;)

The system was built from nixpkgs 18.03.133154.f094fd6379b.

cc @grahamc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45588
