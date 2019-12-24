From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Tue, 24 Dec 2019 17:35:41 +0000
Message-ID: <73223.rc361205380@nixpkgs.nixlore.dev>
In-Reply-To: <73223.rc361200421@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev> <73223.rc361200421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#discussion_r361205380
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -133,14 +128,16 @@ let
> [...]
> -          group = poolOpts.group;
> +        settings = mapAttrs (name: mkDefault) {
> +          "listen" = poolOpts.socket;
> +          "listen.owner" = poolOpts.user;
> +          "listen.group" = poolOpts.group;
> +          "listen.mode" = "0660";
> +          "user" = poolOpts.user;
> +          "group" = poolOpts.group;

my example patch
```
diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index 31f4ae5445f..9e0177c22c8 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -5,8 +5,6 @@ with lib;
 let
   cfg = config.services.phpfpm;

-  runtimeDir = "/run/phpfpm";
-
   toStr = value:
     if true == value then "yes"
     else if false == value then "no"
@@ -42,7 +40,7 @@ let
       options = {
         socket = mkOption {
           type = types.str;
-          default = "${runtimeDir}/${name}.sock";
+          default = "/run/phpfpm-${name}/${name}.sock";
           readOnly = true;
           description = ''
             Path to the unix socket file on which to accept FastCGI requests.
@@ -136,8 +134,6 @@ let
           "listen.owner" = poolOpts.user;
           "listen.group" = poolOpts.group;
           "listen.mode" = "0660";
-          "user" = poolOpts.user;
-          "group" = poolOpts.group;
         };
       };
     };
@@ -147,6 +143,7 @@ in {
     (mkRemovedOptionModule [ "services" "phpfpm" "poolConfigs" ] "Use services.phpfpm.pools instead.")
     (mkRemovedOptionModule [ "services" "phpfpm" "phpIni" ] "")
     (mkRemovedOptionModule [ "services" "phpfpm" "listen" ] "Reference the read-only option config.services.phpfpm.pools.<name>.socket to access the path of your socket.")
+  ];

   options = {
     services.phpfpm = {
@@ -329,6 +326,8 @@ in {
           KillMode = mkIf createSocket "process";
           User = poolOpts.user;
           Group = poolOpts.group;
+          RuntimeDirectory = "phpfpm-${pool}";
+          RuntimeDirectoryMode = "0750";
         };
       }
     ) cfg.pools;

```
