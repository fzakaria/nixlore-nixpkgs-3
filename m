From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ccacheStdenv needs multiple outputs
Date: Sat, 30 Apr 2016 01:23:01 +0000
Message-ID: <15092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15092
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

ccacheStdenv needs multiple outputs (I think) in order to compile packages like rustUnstable.
### Steps to reproduce
- Enable ccacheStdenv with `replaceStdenv = { pkgs }: pkgs.ccacheStdenv;`
- Attempt to install rustUnstable with `nix-env -iA rustUnstable`
#### Actual result

The build fails with this error message:

```
[aneesh@cheetah nixpkgs]$ nix-env -iA rustUnstable
installing ‘cargo-2016-03-20’
installing ‘rustRegistry-2016-04-23-ae2c405’
installing ‘rustc-2016-03-22-g6cc502c’
error: attribute ‘lib’ missing, at /home/aneesh/workspace/nixpkgs/pkgs/development/compilers/rustc/generic.nix:116:31
(use ‘--show-trace’ to show detailed location information)
```

The line in question is

```
               --set-rpath "${stdenv.cc.cc.lib}/lib/:${stdenv.cc.cc.lib}/lib64/" \
```

which is expecting a lib output for the stdenv.
#### Expected result

The `rustUnstable` derivation is built and installed.
## Technical details
- System: 

```
[aneesh@cheetah ~]$ lsb_release -a
LSB Version:    1.4
Distributor ID: Arch
Description:    Arch Linux
Release:        rolling
Codename:       n/a
```
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `"16.09pre-git"`

I'm able to build and install `rustUnstable` if I comment out the line enabling `ccacheStdenv` in my config.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15092
