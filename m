From: "Sam Griffin" <sam.griffin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cleanup per Lethalman's suggestions
Date: Sun, 31 Aug 2014 16:46:30 +0000
Message-ID: <3904.patch.ec8e4d23f111@nixpkgs.nixlore.dev>
In-Reply-To: <3904@nixpkgs.nixlore.dev>
References: <3904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3904/commits/ec8e4d23f11132e2433fcb4d976f646b3164bf61
X-GitHub-Login: sfultong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/vpnc.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/vpnc.nix b/nixos/modules/config/vpnc.nix
index 956a4c7d3fdb..e79e4d1c20f8 100644
--- a/nixos/modules/config/vpnc.nix
+++ b/nixos/modules/config/vpnc.nix
@@ -6,8 +6,8 @@ let
   cfg = config.networking.vpnc;
   mkServiceDef = name: value:
     {
-      source = builtins.toFile "${name}.conf" value;
-      target = "vpnc/${name}.conf";
+      name = "vpnc/${name}.conf";
+      value = { text = value; };
     };
 
 in
@@ -35,7 +35,7 @@ in
     };
   };
 
-  config.environment.etc = mapAttrsToList mkServiceDef cfg.services;
+  config.environment.etc = mapAttrs' mkServiceDef cfg.services;
 }
 
 
