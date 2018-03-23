From: "jammerful" <jammerful@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/shibboleth-sp: Add Logging Configuration File Option
Date: Fri, 23 Mar 2018 17:22:20 +0000
Message-ID: <37708.patch.467612ee47de@nixpkgs.nixlore.dev>
In-Reply-To: <37708@nixpkgs.nixlore.dev>
References: <37708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37708/commits/467612ee47dee03cdb1621cdaea0012e272f534d
X-GitHub-Login: jammerful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows us to control where shibboleth logs to or its log level.
---
 nixos/modules/services/security/shibboleth-sp.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/security/shibboleth-sp.nix b/nixos/modules/services/security/shibboleth-sp.nix
index 5908f727d535..104bb38af1d1 100644
--- a/nixos/modules/services/security/shibboleth-sp.nix
+++ b/nixos/modules/services/security/shibboleth-sp.nix
@@ -1,3 +1,7 @@
+# You can control shibboleth's behavior through various environmental variables described here:
+# https://wiki.shibboleth.net/confluence/display/SHIB2/NativeSPEnvironment
+# We only expose the basic ones here, like config and logging configuration.
+
 {pkgs, config, lib, ...}:
 
 with lib;
@@ -18,6 +22,12 @@ in {
         description = "Path to shibboleth config file";
       };
 
+      loggingConfigFile = mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        description = "Path of a logging config for shibboleth to use";
+      };
+
       fastcgi.enable = mkOption {
         type = types.bool;
         default = false;
@@ -43,6 +53,7 @@ in {
       description = "Provides SSO and federation for web applications";
       after       = lib.optionals cfg.fastcgi.enable [ "shibresponder.service" "shibauthorizer.service" ];
       wantedBy    = [ "multi-user.target" ];
+      environment = if cfg.loggingConfigFile != null then { SHIBSP_LOGGING = "${cfg.loggingConfigFile}"; } else {};
       serviceConfig = {
         ExecStart = "${pkgs.shibboleth-sp}/bin/shibd -F -d ${pkgs.shibboleth-sp} -c ${cfg.configFile}";
       };
