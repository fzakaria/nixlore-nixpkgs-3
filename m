From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata service: fix permissions for apps.plugin
Date: Tue, 02 Jan 2018 19:21:29 +0000
Message-ID: <33331.rc159296026@nixpkgs.nixlore.dev>
In-Reply-To: <33331.rc159268248@nixpkgs.nixlore.dev>
References: <33331@nixpkgs.nixlore.dev> <33331.rc159268248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33331#discussion_r159296026
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -4,19 +4,20 @@ with lib;
>  
>  let
>    cfg = config.services.netdata;
> -
> -  configFile = pkgs.writeText "netdata.conf" cfg.configText;
> +  localConfig = {
> +    global = {
> +      "plugins directory" =  "/run/wrappers/bin ${pkgs.netdata}/libexec/netdata/plugins.d";

what do you think about the following solution?

```diff
╰─ % git diff
diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index 5c78f5203e2..43edc7c5e08 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -4,9 +4,15 @@ with lib;
 let
   cfg = config.services.netdata;
+
+  wrappedPlugins = pkgs.runCommand "wrapped-plugins" {} ''
+    mkdir -p $out/libexec/netdata/plugins.d
+    ln -s /run/wrappers/bin/apps.plugin $out/libexec/netdata/plugins.d/apps.plugin
+  '';
+
   localConfig = {
     global = {
-      "plugins directory" =  "/run/wrappers/bin ${pkgs.netdata}/libexec/netdata/plugins.d";
+      "plugins directory" =  "${wrappedPlugins}/libexec/netdata/plugins.d ${pkgs.netdata}/libexec/netdata/plugins.d";
     };
   };
   mkConfig = generators.toINI {} (recursiveUpdate localConfig cfg.config);
```
