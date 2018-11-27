From: "tv" <tv@krebsco.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: allow overriding lib
Date: Tue, 27 Nov 2018 12:43:49 +0000
Message-ID: <51109.patch.cbbd839bc4c6@nixpkgs.nixlore.dev>
In-Reply-To: <51109@nixpkgs.nixlore.dev>
References: <51109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51109/commits/cbbd839bc4c651e5c8b64bfe613fa47268c43509
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows overriding the `lib` argument used in configurations, which in
turn allows using library functions while working with imports, like
e.g.:

```
{ lib, ... }: {
  imports = lib.my-imports-generator;
}
```

The same wouldn't be possible with `pkgs.lib`, as it would cause an
infinite recursion.
---
 nixos/default.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/default.nix b/nixos/default.nix
index 45da78e9261c..f7d54a9cea1d 100644
--- a/nixos/default.nix
+++ b/nixos/default.nix
@@ -1,4 +1,13 @@
+let
+  looks-like-nixos-lib = { path, prefix }:
+    prefix == "nixos-lib" ||
+    (prefix == "" && builtins.pathExists "${path}/nixos-lib");
+in
+
 { configuration ? import ./lib/from-env.nix "NIXOS_CONFIG" <nixos-config>
+, lib ? if builtins.any looks-like-nixos-lib builtins.nixPath
+          then import <nixos-lib>
+          else import ../lib
 , system ? builtins.currentSystem
 }:
 
@@ -7,12 +16,18 @@ let
   eval = import ./lib/eval-config.nix {
     inherit system;
     modules = [ configuration ];
+    specialArgs = {
+      inherit lib;
+    };
   };
 
   # This is for `nixos-rebuild build-vm'.
   vmConfig = (import ./lib/eval-config.nix {
     inherit system;
     modules = [ configuration ./modules/virtualisation/qemu-vm.nix ];
+    specialArgs = {
+      inherit lib;
+    };
   }).config;
 
   # This is for `nixos-rebuild build-vm-with-bootloader'.
@@ -23,6 +38,9 @@ let
         ./modules/virtualisation/qemu-vm.nix
         { virtualisation.useBootLoader = true; }
       ];
+    specialArgs = {
+      inherit lib;
+    };
   }).config;
 
 in
