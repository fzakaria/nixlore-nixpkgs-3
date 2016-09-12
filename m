From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] asterisk module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:54:08 +0000
Message-ID: <18526.patch.cc754d84da11@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/cc754d84da110a45ae8bf7d7bb4fdf5a0ff79abb
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/asterisk.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/asterisk.nix b/nixos/modules/services/networking/asterisk.nix
index 13617a1b6c58..c48631025c87 100644
--- a/nixos/modules/services/networking/asterisk.nix
+++ b/nixos/modules/services/networking/asterisk.nix
@@ -81,13 +81,7 @@ in
 {
   options = {
     services.asterisk = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to enable the Asterisk PBX server.
-        '';
-      };
+      enable = mkEnableOption "the Asterisk PBX server";
 
       extraConfig = mkOption {
         default = "";
