From: "Matthijs Steen" <emailmatthijs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] allow changing lib, but only for NixOS configurations
Date: Sun, 09 Dec 2018 21:20:23 +0000
Message-ID: <51797.patch.64b514c97108@nixpkgs.nixlore.dev>
In-Reply-To: <51797@nixpkgs.nixlore.dev>
References: <51797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51797/commits/64b514c97108b849004d529c35f625a76734176e
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/eval-config.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index 5f05b037bdde..a786fecf22da 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -23,7 +23,7 @@
 , # !!! See comment about check in lib/modules.nix
   check ? true
 , prefix ? []
-, lib ? import ../../lib
+, lib ? import (let res = builtins.tryEval <nixos-lib>; in if res.success then res.value else ../../lib)
 }:
 
 let extraArgs_ = extraArgs; pkgs_ = pkgs;
@@ -54,7 +54,7 @@ in rec {
     modules = modules ++ extraModules ++ baseModules ++ [ pkgsModule ];
     args = extraArgs;
     specialArgs =
-      { modulesPath = builtins.toString ../modules; } // specialArgs;
+      { modulesPath = builtins.toString ../modules; } // specialArgs // { inherit lib; };
   }) config options;
 
   # These are the extra arguments passed to every module.  In
