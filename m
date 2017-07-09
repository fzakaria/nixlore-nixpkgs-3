From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] auditd: nitpicks
Date: Sun, 09 Jul 2017 15:39:10 +0000
Message-ID: <27261.patch.70b9d8a39ae7@nixpkgs.nixlore.dev>
In-Reply-To: <27261@nixpkgs.nixlore.dev>
References: <27261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27261/commits/70b9d8a39ae77519d33ff9335385c604f800152a
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/auditd.nix | 21 ++++-----------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
index 5b9d1ee0accb..319dce9a6c55 100644
--- a/nixos/modules/security/auditd.nix
+++ b/nixos/modules/security/auditd.nix
@@ -2,23 +2,11 @@
 
 with lib;
 
-let
-  cfg = config.security.auditd;
-in {
-  options = {
-    security.auditd = {
-      enable = mkOption {
-        type        = types.bool;
-        default     = false;
-        description = ''
-          Whether to enable the Linux Audit daemon.
-        '';
-      };
-    };
-  };
+{
+  options.security.auditd.enable = mkEnableOption "the Linux Audit daemon";
 
-  config = {
-    systemd.services.auditd = mkIf cfg.enable {
+  config = mkIf config.security.auditd.enable {
+    systemd.services.auditd = {
       description = "Linux Audit daemon";
       wantedBy = [ "basic.target" ];
 
@@ -27,7 +15,6 @@ in {
         ConditionSecurity = [ "audit" ];
       };
 
-
       path = [ pkgs.audit ];
 
       serviceConfig = {
