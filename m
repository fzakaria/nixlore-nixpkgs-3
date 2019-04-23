From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Tue, 23 Apr 2019 20:37:49 +0000
Message-ID: <55413.rc277861144@nixpkgs.nixlore.dev>
In-Reply-To: <55413.rc277777103@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev> <55413.rc277777103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277861144
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden_rs/default.nix b/nixos/modules/services/security/bitwarden_rs/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +
> +        The available configuration options can be found in the environment template file:
> +        https://github.com/dani-garcia/bitwarden_rs/blob/1.8.0/.env.template
> +      '';
> +      apply = config: let cfg = {
> +        dataFolder = "/var/lib/bitwarden_rs";
> +        webVaultEnabled = true;
> +      } // config; in cfg // optionalAttrs (cfg.webVaultEnabled && !(cfg ? webVaultFolder)) {

Alright I think apply can indeed not be gotten rid of, but I'd still put whatever you can in the `config` section, then the module system can handle the merging:
```diff
diff --git a/nixos/modules/services/security/bitwarden_rs/default.nix b/nixos/modules/services/security/bitwarden_rs/default.nix
index c0882711cd6..df64f38631d 100644
--- a/nixos/modules/services/security/bitwarden_rs/default.nix
+++ b/nixos/modules/services/security/bitwarden_rs/default.nix
@@ -69,24 +69,17 @@ in {
         The available configuration options can be found in
         <link xlink:href="https://github.com/dani-garcia/bitwarden_rs/blob/1.8.0/.env.template">the environment template file</link>.
       '';
-      apply = config: let cfg = {
-        dataFolder = "/var/lib/bitwarden_rs";
-        webVaultEnabled = true;
-      } // config // {
-        inherit (cfg) domain;
-      }; in cfg // optionalAttrs (cfg.webVaultEnabled && !(cfg ? webVaultFolder)) {
+      apply = config: optionalAttrs config.webVaultEnabled {
         webVaultFolder = "${pkgs.bitwarden_rs-vault}/share/bitwarden_rs/vault";
-      };
+      } // config;
     };
   };
 
   config = mkIf cfg.enable {
-    assertions = singleton {
-      assertion = cfg.config.dataFolder == "/var/lib/bitwarden_rs";
-      message = ''
-        Due to the way bitwarden_rs's systemd service has been setup it is not possible to change the data folder
-        to something other than the default location (/var/lib/bitwarden_rs).
-      '';
+    services.bitwarden_rs.config = {
+      dataFolder = "/var/lib/bitwarden_rs";
+      webVaultEnabled = mkDefault true;
+      domain = mkDefault cfg.domain;
     };
 
     users.users.bitwarden_rs = { inherit group; };
```
I also made the `apply` a bit simpler by switching the order of the arguments to `//` (then `webVaultFolder` from config overrides the default one). Feel free to keep the assertion in if you want, I personally don't think it's needed.
