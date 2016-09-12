From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] kerberos module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:54:37 +0000
Message-ID: <18526.patch.68f36ff62f36@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/68f36ff62f36033ee1aef5039f8bbdf4f36fa793
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

import mkImportOption
---
 nixos/modules/services/system/kerberos.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/system/kerberos.nix b/nixos/modules/services/system/kerberos.nix
index 4f2e2fdf662b..c2ad24cce7c2 100644
--- a/nixos/modules/services/system/kerberos.nix
+++ b/nixos/modules/services/system/kerberos.nix
@@ -2,7 +2,7 @@
 
 let
 
-  inherit (lib) mkOption mkIf singleton;
+  inherit (lib) mkEnableOption mkOption mkIf singleton;
 
   inherit (pkgs) heimdalFull;
 
@@ -17,12 +17,7 @@ in
 
     services.kerberos_server = {
 
-      enable = mkOption {
-        default = false;
-        description = ''
-          Enable the kerberos authentification server.
-        '';
-      };
+      enable = mkEnableOption "the kerberos authentification server";
 
     };
 
