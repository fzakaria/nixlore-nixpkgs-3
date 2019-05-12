From: "mkovaxx" <mkovaxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Derivation fails, seems to be location-sensitive
Date: Sun, 12 May 2019 10:15:28 +0000
Message-ID: <61357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61357
X-GitHub-Login: mkovaxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A derivation (to build CGAL) seems to be sensitive to where it is located in the file system.

Context: I'm trying to patch CGAL (with the changes below) so that I can proceed with my work before its next release is published.
https://github.com/CGAL/cgal/pull/3876

### Steps to reproduce

```
git clone git@github.com:mkovacs/repro-cgal-nef3-triangulation-bug.git
cd repro-cgal-nef3-triangulation-bug
nix-build
```

The subfolder `CGAL` contains the same derivation as `nixpkgs`:
https://github.com/mkovacs/repro-cgal-nef3-triangulation-bug/blob/46237630df558e77005a850ed2e109c74448bfba/CGAL/default.nix
https://github.com/NixOS/nixpkgs/blob/01e2e11ea5fb67f028abc01851772d3baba3a4b3/pkgs/development/libraries/CGAL/default.nix

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-17763-Microsoft, Ubuntu, 18.04.1 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.1`
 - channels(mate): `"nixpkgs-19.03pre167327.11cf7d6e1ff"`
 - nixpkgs: `/home/mate/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61357
