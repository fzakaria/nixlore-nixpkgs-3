From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Tue, 23 Apr 2019 18:54:31 +0000
Message-ID: <55413.rc277823940@nixpkgs.nixlore.dev>
In-Reply-To: <55413.rc277777103@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev> <55413.rc277777103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277823940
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

In that case this is what I'd do:
```diff
diff --git a/nixos/modules/services/security/bitwarden_rs/default.nix b/nixos/modules/services/security/bitwarden_rs/default.nix
index d41b6e0dbd1..0b9d6037cf1 100644
--- a/nixos/modules/services/security/bitwarden_rs/default.nix
+++ b/nixos/modules/services/security/bitwarden_rs/default.nix
@@ -60,22 +60,13 @@ in {
         The available configuration options can be found in the environment template file:
         https://github.com/dani-garcia/bitwarden_rs/blob/1.8.0/.env.template
       '';
-      apply = config: let cfg = {
-        dataFolder = "/var/lib/bitwarden_rs";
-        webVaultEnabled = true;
-      } // config; in cfg // optionalAttrs (cfg.webVaultEnabled && !(cfg ? webVaultFolder)) {
-        webVaultFolder = "${pkgs.bitwarden_rs-vault}/share/bitwarden_rs/vault";
-      };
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
+      webVaultFolder = "${pkgs.bitwarden_rs-vault}/share/bitwarden_rs/vault";
     };
 
     users.users.bitwarden_rs = { inherit group; };
```

I don't think the assertion is necessary, because the user would have to use `mkForce` to set it, at which point they should realized that they need to change the module to have their special value work.
