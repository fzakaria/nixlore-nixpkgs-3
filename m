From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Very slow evaluation and huge RAM usage with many nixos-containers
Date: Tue, 06 Aug 2019 11:42:28 +0000
Message-ID: <65690.c518633718@nixpkgs.nixlore.dev>
In-Reply-To: <65690@nixpkgs.nixlore.dev>
References: <65690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65690#issuecomment-518633718
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I have a new record for evaluating 100 containers. It took around 7Gb RAM:
```
$ time env N=100 NIX_PATH= nix show-derivation -f ./nixos system --arg configuration '{lib, pkgs, ...}: { 
    boot.loader.grub.devices = ["nodev"]; 
    fileSystems."/".device = "nodev"; 
    documentation.nixos.enable = false; 

    containers = lib.genAttrs (map (i: "target${toString i}") (lib.range 1 (lib.toInt (builtins.getEnv "N")))) (_: { 
        config.nixpkgs.pkgs = lib.mkOverride 0 pkgs;
        config.services.postgresql.enable = true; 
        config.documentation.nixos.enable = false;
    }); }' > /dev/null

real    0m52,887s
user    1m15,342s
sys     0m3,144s
```
