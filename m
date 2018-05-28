From: "pandaman64" <pandaman64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.cairocffi is broken
Date: Mon, 28 May 2018 17:11:02 +0000
Message-ID: <41183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41183
X-GitHub-Login: pandaman64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
A test of `cairocffi` fails due to a segmentation fault, causing building cairocffi impossible.


### Steps to reproduce
Clone the latest upstream. Then,
```
$ nix-build -A pythonPackages.cairocffi
```
or
```
$ nix-build -A python3Packages.cairocffi
```

## Technical details
Logs:
(python2) https://pastebin.com/BEig2Li2
(python3) https://pastebin.com/mseEACEj

Both of them fails at the same line.

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
$ nix-shell -p nix-info --run 'nix-info -m'
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.29, NixOS, 18.09pre133640.ea145b68a01 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(pan): `"nixpkgs-18.09pre133932.ee28e35ba37"`
 - channels(root): `"nixos-18.09pre133640.ea145b68a01"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41183
