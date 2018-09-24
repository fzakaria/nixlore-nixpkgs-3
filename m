From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: fix script syntax and VM args
Date: Mon, 24 Sep 2018 23:38:18 +0000
Message-ID: <34409.c424160001@nixpkgs.nixlore.dev>
In-Reply-To: <34409@nixpkgs.nixlore.dev>
References: <34409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34409#issuecomment-424160001
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break `config.system.build.virtualBoxOVA` for me.
```sh
          nix-build "<nixpkgs/nixos>" \
            -A config.system.build.virtualBoxOVA \
            -I nixos-config=vm.nix
```
vm.nix
```nix
{ config, pkgs, lib, ... }:

{
  imports =
    [
      <nixpkgs/nixos/modules/virtualisation/virtualbox-image.nix>
    ];

  virtualbox = {
    baseImageSize = 64 * 1024;
    memorySize = 2048;
  };

  nixpkgs = {
    config = {
      allowUnfree = true;
    };
  };
}

```
```
error: while evaluating the attribute 'diskInterface' of the derivation 'nixos-ova-19.03.git.703d5ff-x86_64-linux' at $HOME/Downloads/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:177:11:
attribute 'diskInterface' missing, at $HOME/Downloads/nixpkgs/pkgs/build-support/vm/default.nix:316:24
```
