From: "fmway" <fmway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible to exclude some package from environment.systemPackages?
Date: Wed, 30 Sep 2026 10:06:44 +0000
Message-ID: <32405.c5909016799@nixpkgs.nixlore.dev>
In-Reply-To: <32405@nixpkgs.nixlore.dev>
References: <32405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32405#issuecomment-5909016799
X-GitHub-Login: fmway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old thread, you can use what i did [2 years ago](https://github.com/fmway/conf/blob/e8cdcab06f02f98fc7d34d6768c7434c391fba92/modules/system-path.nix) by adding `utils.removePackagesByName systemPackages excludePackages`
- module
  ```nix
  { config , lib , pkgs , modulesPath , utils, ... }: let
    contextModule = "config/system-path.nix";
    defaultModule = import "${modulesPath}/${contextModule}" { inherit config lib pkgs modulesPath utils; };
    cfg = config.environment;
  in {
    disabledModules = [ contextModule ];
    options = defaultModule.options // {
      environment = defaultModule.options.environment // {
        systemPackages = let
          self = defaultModule.options.environment.systemPackages;
        in self // {
          type = self.type // {
            merge = loc: defs:
              utils.removePackagesByName (self.type.merge loc defs) cfg.excludePackages;
          };
        };
        excludePackages = lib.mkOption {
          type = with lib.types; listOf package;
          description = "exclude package in `environment.systemPackages`";
          default = [];
        };
      };
    };
    inherit (defaultModule) config;
  }
  ```
- usage
  ```nix
  { pkgs, ... }:
  {
    environment.excludePackages = with pkgs; [
      gitMinimal
      # ...
    ];
  }
  ```
No need to fork nixpkgs. I don't know the performance impact, but it still fast enough.
