From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Very slow evaluation and huge RAM usage with many nixos-containers
Date: Tue, 06 Aug 2019 11:31:29 +0000
Message-ID: <65690.c518630424@nixpkgs.nixlore.dev>
In-Reply-To: <65690@nixpkgs.nixlore.dev>
References: <65690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65690#issuecomment-518630424
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak oh, and btw :smile:  :
```
$ time env N=10 nix-instantiate ./nixos  -A system --arg configuration '{lib, pkgs, ...}: { 
    boot.loader.grub.devices = ["nodev"]; 
    fileSystems."/".device = "nodev"; 
    containers = lib.genAttrs (map (i: "target${toString i}") (lib.range 1 (lib.toInt (builtins.getEnv "N")))) (_: { 
        config.nixpkgs.pkgs = lib.mkOverride 0 pkgs;
        config.services.postgresql.enable = true; 
        config.documentation.nixos.enable = false;                                                                 
    }); }'
real    0m8,067s
user    0m9,671s
sys     0m0,527s
```
