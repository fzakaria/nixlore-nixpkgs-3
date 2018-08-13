From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-index - not work
Date: Mon, 13 Aug 2018 20:54:15 +0000
Message-ID: <44996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44996
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Error running nix-index
```
nix-index --show-trace
+ querying available packages
error: querying available packages failed
caused by: nix-env failed with error: nix-env failed with exit code 1:
error: while querying the derivation named 'gnome-keyring-0.3.1':
while evaluating the attribute 'buildInputs' of the derivation 'gnome-keyring-0.3.1' at /nix/store/haik8pamsqnpxzkphxqf98njm2jwx625-nixos-18.09pre149049.9968d0f053c/nixos/pkgs/stdenv/generic/make-derivation.nix:175:11:
while evaluating 'getOutput' at /nix/store/haik8pamsqnpxzkphxqf98njm2jwx625-nixos-18.09pre149049.9968d0f053c/nixos/lib/attrsets.nix:451:23, called from undefined position:
while evaluating anonymous function at /nix/store/haik8pamsqnpxzkphxqf98njm2jwx625-nixos-18.09pre149049.9968d0f053c/nixos/pkgs/stdenv/generic/make-derivation.nix:113:17, called from undefined position:
attribute 'gnome-keyring' missing, at /nix/store/haik8pamsqnpxzkphxqf98njm2jwx625-nixos-18.09pre149049.9968d0f053c/nixos/pkgs/development/haskell-modules/hackage-packages.nix:85145:10
```
## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.62, NixOS, 18.09pre149049.9968d0f053c (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1pre6338_45bcf541`
 - channels(root): `"nixos-18.09pre149049.9968d0f053c"`
 - channels(user): `"nixos-18.09pre149002.cfa49751c7f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44996
