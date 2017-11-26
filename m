From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-info one-liner from issue template don't work on darwin
Date: Sun, 26 Nov 2017 23:23:08 +0000
Message-ID: <32088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32088
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
imac:~ davidak$ nix-shell -p nix-info --run "nix-info -m"
error: undefined variable ‘nix-info’ at (string):1:66
(use ‘--show-trace’ to show detailed location information)

imac:~ davidak$ nix-env -i nix-info
error: selector ‘nix-info’ matches no derivations

imac:~ davidak$ nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable

imac:~ davidak$ nix-env -iA nixpkgs.nix-info
warning: name collision in input Nix expressions, skipping ‘/Users/davidak/.nix-defexpr/channels_root/nixpkgs’
installing ‘nix-info’
these paths will be fetched (11.09 MiB download, 52.92 MiB unpacked)
...

imac:~ davidak$ nix-info -m
 - system: `"x86_64-darwin"`
 - host os: `Darwin 14.5.0, macOS 10.10.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.13`
 - channels(davidak): `"nixpkgs-18.03pre121255.45a85eaceb"`
 - channels(root): `"nixpkgs-17.09pre111402.998a0e818e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```

cc @grahamc 

## Technical details

see above :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32088
