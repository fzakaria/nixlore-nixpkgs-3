From: "Igor Pashev" <pashev.igor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use lib instead of pkgs.lib
Date: Mon, 17 Nov 2014 17:30:51 +0000
Message-ID: <5018.patch.2b91426920cf@nixpkgs.nixlore.dev>
In-Reply-To: <5018@nixpkgs.nixlore.dev>
References: <5018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5018/commits/2b91426920cf26ac2925312262483d6740eb5113
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usage of pkgs.lib may cause infinite recursion
---
 nixos/modules/services/backup/crashplan.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/backup/crashplan.nix b/nixos/modules/services/backup/crashplan.nix
index 1862709b1365..74643d1d4635 100644
--- a/nixos/modules/services/backup/crashplan.nix
+++ b/nixos/modules/services/backup/crashplan.nix
@@ -1,4 +1,4 @@
-{ config, pkgs, ... }:
+{ config, pkgs, lib, ... }:
 
 let
   cfg = config.services.crashplan;
@@ -6,7 +6,7 @@ let
   varDir = "/var/lib/crashplan";
 in
 
-with pkgs.lib;
+with lib;
 
 {
   options = {
@@ -60,4 +60,4 @@ with pkgs.lib;
       };
     };
   };
-}
\ No newline at end of file
+}
