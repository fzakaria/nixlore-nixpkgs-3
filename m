From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] apparmor module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:53:04 +0000
Message-ID: <18526.patch.680a5193e15d@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/680a5193e15d5e3cb552d51d4a38458ed65559f5
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

import mkEnableOption
---
 nixos/modules/security/apparmor.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
index 202639f98701..6a7407c415fd 100644
--- a/nixos/modules/security/apparmor.nix
+++ b/nixos/modules/security/apparmor.nix
@@ -1,18 +1,14 @@
 { config, lib, pkgs, ... }:
 
 let
-  inherit (lib) mkIf mkOption types concatMapStrings;
+  inherit (lib) mkEnableOption mkIf mkOption types concatMapStrings;
   cfg = config.security.apparmor;
 in
 
 {
    options = {
      security.apparmor = {
-       enable = mkOption {
-         type = types.bool;
-         default = false;
-         description = "Enable the AppArmor Mandatory Access Control system.";
-       };
+       enable = mkEnableOption "the AppArmor Mandatory Access Control system";
        profiles = mkOption {
          type = types.listOf types.path;
          default = [];
