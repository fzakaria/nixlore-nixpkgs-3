From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Very slow evaluation and huge RAM usage with many nixos-containers
Date: Tue, 06 Aug 2019 11:26:46 +0000
Message-ID: <65690.c518629061@nixpkgs.nixlore.dev>
In-Reply-To: <65690@nixpkgs.nixlore.dev>
References: <65690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65690#issuecomment-518629061
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp maybe a bit, but then the ability to specify custom imports is lost.

As for multiple `pkgs` evaluation, there already exists https://github.com/NixOS/nix/commit/0395b9b94af56bb814810a32d680c606614b29e0

But your idea about not evaluating pkgs multiple times is nice:
```
$ time env N=10 nix-instantiate ./nixos  -A system --arg configuration '{lib, pkgs, ...}: { 
    boot.loader.grub.devices = ["nodev"]; 
    fileSystems."/".device = "nodev"; 
    containers = lib.genAttrs (map (i: "target${toString i}") (lib.range 1 (lib.toInt (builtins.getEnv "N")))) (_: { 
        /*config.nixpkgs.pkgs = lib.mkOverride 0 pkgs;*/ 
        config.services.postgresql.enable = true; 
    }); }'
real    0m27,960s
user    0m34,359s
sys     0m1,252s

$ time env N=10 nix-instantiate ./nixos  -A system --arg configuration '{lib, pkgs, ...}: { 
    boot.loader.grub.devices = ["nodev"]; 
    fileSystems."/".device = "nodev"; 
    containers = lib.genAttrs (map (i: "target${toString i}") (lib.range 1 (lib.toInt (builtins.getEnv "N")))) (_: { 
        config.nixpkgs.pkgs = lib.mkOverride 0 pkgs;
        config.services.postgresql.enable = true; 
    }); }'

real    0m24,623s
user    0m33,506s
sys     0m0,965s
```
