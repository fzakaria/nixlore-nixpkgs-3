From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: fix apply global phpOptions
Date: Tue, 05 Nov 2019 19:46:57 +0000
Message-ID: <72767.r311997047@nixpkgs.nixlore.dev>
In-Reply-To: <72767@nixpkgs.nixlore.dev>
References: <72767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72767#pullrequestreview-311997047
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@Izorkin please try this instead:
```
~/nixpkgs> git diff
diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index 4ab7e3f0c0a..f33a740abeb 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -69,8 +69,6 @@ let
 
         phpOptions = mkOption {
           type = types.lines;
-          default = cfg.phpOptions;
-          defaultText = "config.services.phpfpm.phpOptions";
           description = ''
             "Options appended to the PHP configuration file <filename>php.ini</filename> used for this PHP-FPM pool."
           '';
@@ -137,6 +135,7 @@ let
       config = {
         socket = if poolOpts.listen == "" then "${runtimeDir}/${name}.sock" else poolOpts.listen;
         group = mkDefault poolOpts.user;
+        phpOptions = mkBefore cfg.phpOptions;
 
         settings = mapAttrs (name: mkDefault){
           listen = poolOpts.socket;
```
This would allow you to customize much further, more flexibility.
```
services.phpfpm.phpOptions = ''
  ; changes to apply to every php.ini file
'';
services.phpfpm.pools.pool1.phpOptions = ''
  ; changes which will be appended onto services.phpfpm.phpOptions for this pool
'';
services.phpfpm.pools.pool2.phpOptions = mkForce ''
  ; changes which will overwrite services.phpfpm.phpOptions for this pool
'';
```
