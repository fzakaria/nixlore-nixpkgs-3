From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] exim module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:53:40 +0000
Message-ID: <18526.patch.64d3dc61aa16@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/64d3dc61aa16e478f561b6ebb1a5a7d1226a0c27
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

import mkEnableOption
---
 nixos/modules/services/mail/exim.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/mail/exim.nix b/nixos/modules/services/mail/exim.nix
index e0890d96a88b..ff2bf50e3378 100644
--- a/nixos/modules/services/mail/exim.nix
+++ b/nixos/modules/services/mail/exim.nix
@@ -1,7 +1,7 @@
 { config, lib, pkgs, ... }:
 
 let
-  inherit (lib) mkIf mkOption singleton types;
+  inherit (lib) mkEnableOption mkIf mkOption singleton types;
   inherit (pkgs) coreutils exim;
   cfg = config.services.exim;
 in
@@ -14,11 +14,7 @@ in
 
     services.exim = {
 
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Whether to enable the Exim mail transfer agent.";
-      };
+      enable = mkEnableOption "the Exim mail transfer agent";
 
       config = mkOption {
         type = types.string;
