From: "Svein Ove Aas" <sveina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: Allow passing modules in programmatically
Date: Sat, 17 Nov 2018 14:24:44 +0000
Message-ID: <50501.patch.30fac3d11775@nixpkgs.nixlore.dev>
In-Reply-To: <50501@nixpkgs.nixlore.dev>
References: <50501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50501/commits/30fac3d117752a3d5925938511b79f8ce83a398f
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/default.nix b/nixos/default.nix
index 45da78e9261c..57f05383e102 100644
--- a/nixos/default.nix
+++ b/nixos/default.nix
@@ -1,18 +1,19 @@
 { configuration ? import ./lib/from-env.nix "NIXOS_CONFIG" <nixos-config>
 , system ? builtins.currentSystem
+, modules ? []
 }:
 
 let
 
   eval = import ./lib/eval-config.nix {
     inherit system;
-    modules = [ configuration ];
+    modules = [ configuration ] ++ modules;
   };
 
   # This is for `nixos-rebuild build-vm'.
   vmConfig = (import ./lib/eval-config.nix {
     inherit system;
-    modules = [ configuration ./modules/virtualisation/qemu-vm.nix ];
+    modules = [ configuration ./modules/virtualisation/qemu-vm.nix ] ++ modules;
   }).config;
 
   # This is for `nixos-rebuild build-vm-with-bootloader'.
@@ -22,7 +23,7 @@ let
       [ configuration
         ./modules/virtualisation/qemu-vm.nix
         { virtualisation.useBootLoader = true; }
-      ];
+      ] ++ modules;
   }).config;
 
 in
