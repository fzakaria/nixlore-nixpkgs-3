From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: missing sensor.mqtt in component-packages.nix
Date: Thu, 21 Feb 2019 08:56:03 +0000
Message-ID: <55958.c465915759@nixpkgs.nixlore.dev>
In-Reply-To: <55958@nixpkgs.nixlore.dev>
References: <55958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55958#issuecomment-465915759
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really have no idea what's going on. The way I test this is by having a file `/home/rschuetz/test-nixos/configuration.nix` with the following content:
```nix
{ ... }:

{
  imports = [
    /etc/nixos/hardware-configuration.nix
  ];

  boot.loader.systemd-boot.enable = true;

  services.home-assistant = {
    enable = true;
    package = (import <unstable> {}).home-assistant;
    config = {
      sensor = [
        {
          name = "Temperature room";
          platform = "mqtt";
          state_topic = "sensors/temperature/room";
          qos = 0;
          unit_of_measurement = "°C";
        }
      ];
    };
  };
}
```
and a checkout of the `release-18.09` branch with the following diff at `/home/rschuetz/dev/nixpkgs`:
```diff
diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
index 0756e81612a..441fcb30569 100644
--- a/nixos/modules/services/misc/home-assistant.nix
+++ b/nixos/modules/services/misc/home-assistant.nix
@@ -10,7 +10,7 @@ let
     (builtins.toJSON (if cfg.applyDefaultConfig then
     (lib.recursiveUpdate defaultConfig cfg.config) else cfg.config));
 
-  availableComponents = pkgs.home-assistant.availableComponents;
+  availableComponents = cfg.package.availableComponents;
 
   # Given component "parentConfig.platform", returns whether config.parentConfig
   # is a list containing a set with set.platform == "platform".
```
When building the configuration I get
```
$ NIXOS_CONFIG=/home/rschuetz/test-nixos/configuration.nix nixos-rebuild build -I nixpkgs=/home/rschuetz/dev/nixpkgs -I unstable=https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz
building Nix...
building the system configuration...
error: stack overflow (possible infinite recursion)
```
What's strange is that there is no error when `/home/rschuetz/dev/nixpkgs` points to the `master` branch with the diff applied.
Maybe @peterhoeg or @FRidh have a clue.
