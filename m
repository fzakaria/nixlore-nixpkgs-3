From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.importify broken
Date: Sat, 09 Jun 2018 13:00:47 +0000
Message-ID: <41751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41751
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The `haskellPackages.importify` package does not compile.

The executable itself compiles fine, but it seems like the derivation tries to run the tests, which in turn try to spawn a process executing `stack` which is not present in the specified build environment, causing the build to fail with

    importify-test: stack: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)


### Steps to reproduce
`nix-shell -p haskellPackages.importify`


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.38, NixOS, 18.03.132597.9df3c53f38b (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(merlin): `""`
 - channels(root): `"nixos-18.03.132597.9df3c53f38b, nixos-unstable-18.03pre123130.1bc288591ea"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41751
