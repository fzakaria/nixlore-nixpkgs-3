From: "pasunboneleve" <pasunboneleve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.6-jupyter-1.0.0 fails to install on Mac
Date: Thu, 12 Apr 2018 12:07:00 +0000
Message-ID: <38840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38840
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am unable to install `jupyter` on Mac. Works on `Nixos`.

### Steps to reproduce
```
$ nix-env -i python3.6-jupyter-1.0.0 --show-trace
installing 'python3.6-jupyter-1.0.0'
error: while evaluating the attribute 'propagatedBuildInputs' of the derivation 'python3.6-jupyter-1.0.0' at /nix/store/ispccm8khhpmz10d8nf9mlnjd1mjlwpv-nixpkgs-18.09pre134915.0288f77c300/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'python3.6-qtconsole-4.3.1' at /nix/store/ispccm8khhpmz10d8nf9mlnjd1mjlwpv-nixpkgs-18.09pre134915.0288f77c300/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'python3.6-PyQt-5.10' at /nix/store/ispccm8khhpmz10d8nf9mlnjd1mjlwpv-nixpkgs-18.09pre134915.0288f77c300/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute 'buildInputs' of the derivation 'qtwebkit-5.9.1' at /nix/store/ispccm8khhpmz10d8nf9mlnjd1mjlwpv-nixpkgs-18.09pre134915.0288f77c300/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute 'buildInputs' of the derivation 'gstreamer-1.14.0' at /nix/store/ispccm8khhpmz10d8nf9mlnjd1mjlwpv-nixpkgs-18.09pre134915.0288f77c300/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating 'getOutput' at /nix/store/ispccm8khhpmz10d8nf9mlnjd1mjlwpv-nixpkgs-18.09pre134915.0288f77c300/nixpkgs/lib/attrsets.nix:450:23, called from undefined position:
while evaluating anonymous function at /nix/store/ispccm8khhpmz10d8nf9mlnjd1mjlwpv-nixpkgs-18.09pre134915.0288f77c300/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:97:17, called from undefined position:
while evaluating 'callPackageWith' at /nix/store/ispccm8khhpmz10d8nf9mlnjd1mjlwpv-nixpkgs-18.09pre134915.0288f77c300/nixpkgs/lib/customisation.nix:113:35, called from /nix/store/ispccm8khhpmz10d8nf9mlnjd1mjlwpv-nixpkgs-18.09pre134915.0288f77c300/nixpkgs/pkgs/top-level/all-packages.nix:13716:12:
while evaluating 'makeOverridable' at /nix/store/ispccm8khhpmz10d8nf9mlnjd1mjlwpv-nixpkgs-18.09pre134915.0288f77c300/nixpkgs/lib/customisation.nix:72:24, called from /nix/store/ispccm8khhpmz10d8nf9mlnjd1mjlwpv-nixpkgs-18.09pre134915.0288f77c300/nixpkgs/lib/customisation.nix:117:8:
while evaluating anonymous function at /nix/store/ispccm8khhpmz10d8nf9mlnjd1mjlwpv-nixpkgs-18.09pre134915.0288f77c300/nixpkgs/pkgs/os-specific/linux/libcap/default.nix:1:1, called from /nix/store/ispccm8khhpmz10d8nf9mlnjd1mjlwpv-nixpkgs-18.09pre134915.0288f77c300/nixpkgs/lib/customisation.nix:74:12:
assertion failed at /nix/store/ispccm8khhpmz10d8nf9mlnjd1mjlwpv-nixpkgs-18.09pre134915.0288f77c300/nixpkgs/pkgs/os-specific/linux/libcap/default.nix:2:1
```

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.3.0, macOS 10.13.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(myUser): `""`
 - channels(root): `"nixpkgs-18.09pre134915.0288f77c300"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38840
