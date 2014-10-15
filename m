From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make nix-modules available when defining user environments.
Date: Wed, 15 Oct 2014 08:15:48 +0000
Message-ID: <4493.c59171921@nixpkgs.nixlore.dev>
In-Reply-To: <4493@nixpkgs.nixlore.dev>
References: <4493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4493#issuecomment-59171921
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how about make `config.nix` just really a module, since it requires document anyway?

here I introduce `callPackageModule`, when eval,  combine `config` and `pkg` to get the `drv`, the customized package.
```
let
  pkgs = import <nixpkgs> {};

  basic = { config, lib, ... }: {
    options.drv = lib.mkOption {
      type = lib.types.package;
    };

    # document ~/.nixpkgs/config.nix here!
    options.allowUnfree = lib.mkOption {
      description = "whether to allow install unfree things";
      type = lib.types.boolean;
      default = false;
    };
  };

  callPackageModule = pkg: (pkgs.lib.evalModules {
    modules = [ basic pkg pkgs.config ];
    args = { inherit pkgs; };
    check = false; # :-
  }).config.drv;

in {
  xterm-customized = callPackageModule ./xterm.nix;
}
```
xterm.nix:
```
{ config, lib, pkgs, ... }:

with lib; let
  cfg = config.xterm;
in {
  options.xterm = {
    foreground = mkOption {
      description = "foreground color";
      type = types.str;
      default = "grey";
      example = "#000000";
    };

    background = mkOption {
      description = "background color";
      type = types.str;
      default = "black";
      example = "#ffffff";
    };
  };

  config = {
    drv = pkgs.writeScriptBin "xterm" ''
      #!${pkgs.stdenv.shell}
      exec ${pkgs.xterm}/bin/xterm -fg '${cfg.foreground}' -bg '${cfg.background}' "$@"
    '';
  };
}
```
related: #4505
