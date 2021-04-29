From: "nozpheratu" <nozpheratu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add bisq
Date: Thu, 29 Apr 2021 05:01:47 +0000
Message-ID: <69807.c828940399@nixpkgs.nixlore.dev>
In-Reply-To: <69807@nixpkgs.nixlore.dev>
References: <69807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69807#issuecomment-828940399
X-GitHub-Login: nozpheratu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emmanuelrosa I tried using your package:
```nix
 { config, pkgs, ... }:
   
   let
     unstable = import <nixos-unstable> { config = { allowUnfree = true; }; };
     
   in {
     environment.systemPackages = with pkgs; [
       nur.repos.emmanuelrosa.bisq-desktop
       ...
    ];
 }

```
 but got this error:
```
error: anonymous function at /nix/store/y4m88kr7q6m2fgx9qkbjl571bifi8r8b-source/pkgs/applications/blockchains/bisq-desktop/default.nix:1:1 called without required argument 'copyDesktopItems', at /nix/store/7zh35957bxlgpl9hf7phv9pqsc202z0k-nixos-20.03.3324.929768261a3/nixos/lib/customisation.nix:69:16
(use '--show-trace' to show detailed location information)
```
