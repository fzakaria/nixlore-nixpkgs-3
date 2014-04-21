From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild infinite recursion
Date: Mon, 21 Apr 2014 12:37:39 +0000
Message-ID: <2340.c40932628@nixpkgs.nixlore.dev>
In-Reply-To: <2340@nixpkgs.nixlore.dev>
References: <2340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2340#issuecomment-40932628
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minimal service reproducing the problem (the use of `config.system.path`). It used to work until eda854d:

```
{ config, lib, pkgs, ... }:

with lib;

let
  cfg = config.services.xserver.desktopManager.gnome3;
in {

  options = {

    services.xserver.desktopManager.gnome3.enable = mkOption {
      default = false;
      example = true;
      description = "Enable Gnome 3 desktop manager.";
    };

  };

  config = mkIf cfg.enable {

    services.xserver.desktopManager.session = singleton
      { name = "gnome3";
        start = ''
          echo ${config.system.path}
        '';
      };

  };

}
```
