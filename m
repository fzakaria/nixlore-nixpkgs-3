From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] bacula module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:53:09 +0000
Message-ID: <18526.patch.e77fb1b42830@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/e77fb1b42830c34c489f82ed1fd1a7894ae1cd3a
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/bacula.nix | 24 +++---------------------
 1 file changed, 3 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
index 8a26aae75fe9..5ee2f40641c7 100644
--- a/nixos/modules/services/backup/bacula.nix
+++ b/nixos/modules/services/backup/bacula.nix
@@ -165,13 +165,7 @@ let
 in {
   options = {
     services.bacula-fd = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to enable the Bacula File Daemon.
-        '';
-      };
+      enable = mkEnableOption "the Bacula File Daemon";
  
       name = mkOption {
         default = "${config.networking.hostName}-fd";
@@ -225,13 +219,7 @@ in {
     };
 
     services.bacula-sd = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to enable Bacula Storage Daemon.
-        '';
-      };
+      enable = mkEnableOption "Bacula Storage Daemon";
  
       name = mkOption {
         default = "${config.networking.hostName}-sd";
@@ -290,13 +278,7 @@ in {
     };
 
     services.bacula-dir = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to enable Bacula Director Daemon.
-        '';
-      };
+      enable = mkEnableOption "Bacula Director Daemon";
 
       name = mkOption {
         default = "${config.networking.hostName}-dir";
