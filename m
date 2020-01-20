From: "Ben Price" <ben@brprice.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/opendkim: umask, extraConfig options
Date: Mon, 20 Jan 2020 19:34:19 +0000
Message-ID: <78126.patch.46afa661e90c@nixpkgs.nixlore.dev>
In-Reply-To: <78126@nixpkgs.nixlore.dev>
References: <78126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78126/commits/46afa661e90c3bc43a1780a4636766f4b7161ee1
X-GitHub-Login: brprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes the configFile option.
---
 nixos/modules/services/mail/opendkim.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/mail/opendkim.nix b/nixos/modules/services/mail/opendkim.nix
index eb6a426684d4..64458f0aeb45 100644
--- a/nixos/modules/services/mail/opendkim.nix
+++ b/nixos/modules/services/mail/opendkim.nix
@@ -10,12 +10,15 @@ let
 
   keyFile = "${cfg.keyPath}/${cfg.selector}.private";
 
+  cfgCts = optionalString (cfg.umask != null) "UMask ${cfg.umask}\n"
+         + optionalString (cfg.extraConfig != null) cfg.extraConfig;
+
   args = [ "-f" "-l"
            "-p" cfg.socket
            "-d" cfg.domains
            "-k" keyFile
            "-s" cfg.selector
-         ] ++ optionals (cfg.configFile != null) [ "-x" cfg.configFile ];
+         ] ++ optionals (cfgCts != "") [ "-x" (pkgs.writeText "opendkim.conf" cfgCts)];
 
 in {
   imports = [
@@ -40,6 +43,12 @@ in {
         description = "Socket which is used for communication with OpenDKIM.";
       };
 
+      umask = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = "Umask for socket";
+      };
+
       user = mkOption {
         type = types.str;
         default = "opendkim";
@@ -76,8 +85,8 @@ in {
         description = "Selector to use when signing.";
       };
 
-      configFile = mkOption {
-        type = types.nullOr types.path;
+      extraConfig = mkOption {
+        type = types.nullOr types.lines;
         default = null;
         description = "Additional opendkim configuration.";
       };
