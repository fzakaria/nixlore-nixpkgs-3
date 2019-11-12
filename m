From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [19.09] cannot eval gcj, gcj-wrapper
Date: Tue, 12 Nov 2019 05:30:14 +0000
Message-ID: <73271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73271
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On release-19.09, fecedd4433db80f9af12084942a23831f5d04d31 or later, I cannot eval pdftk, which uses gcj:

```
# nix-env --show-trace --builders '' -f /home/at/code/system/nixpkgs -iA pdftk
installing 'pdftk-2.02'
error: while evaluating the attribute 'nativeBuildInputs' of the derivation 'pdftk-2.02' at /home/at/code/system/nixpkgs/pkgs/tools/typesetting/pdftk/default.nix:4:3:
while evaluating the attribute 'cc' of the derivation 'gcj-wrapper-6.5.0' at /home/at/code/system/nixpkgs/pkgs/build-support/cc-wrapper/default.nix:96:3:
while evaluating the attribute 'configureFlags' of the derivation 'gcj-6.5.0' at /home/at/code/system/nixpkgs/pkgs/development/compilers/gcc/6/default.nix:105:3:
while evaluating anonymous function at /home/at/code/system/nixpkgs/pkgs/development/compilers/gcc/common/configure-flags.nix:1:1, called from /home/at/code/system/nixpkgs/pkgs/development/compilers/gcc/6/default.nix:210:20:
assertion failed at /home/at/code/system/nixpkgs/pkgs/development/compilers/gcc/common/configure-flags.nix:24:1
```

Things are fine on the previous commit, 32dfdb0b54dde5b0b2549b687453cda2d8f777ee

**To Reproduce**
Steps to reproduce the behavior:
1. cd ~/code/nixpkgs && git fetch
1. git checkout origin/release-19.09
2. nix-env --show-trace --builders '' -f ~/code/nixpkgs -iA pdftk

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.82-hardened, NixOS, 19.09.git.7edef64 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

cc @Ericson2314, #73181 related

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73271
