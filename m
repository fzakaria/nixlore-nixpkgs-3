From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-functions: remove recurseIntoAttrs
Date: Thu, 15 Nov 2018 15:03:38 +0000
Message-ID: <50405.patch.fe3a8d55c85a@nixpkgs.nixlore.dev>
In-Reply-To: <50405@nixpkgs.nixlore.dev>
References: <50405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50405/commits/fe3a8d55c85ae31679f9ef2e046d6068fd6a08b4
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents from tooling like nix-review/nox-review from trying to build those.
Also we probably don't want to evaluate nixos when updating the nix search index.
---
 pkgs/test/nixos-functions/default.nix | 34 ++++++++++++---------------
 1 file changed, 15 insertions(+), 19 deletions(-)

diff --git a/pkgs/test/nixos-functions/default.nix b/pkgs/test/nixos-functions/default.nix
index c8f7122006f7..b90509edcfce 100644
--- a/pkgs/test/nixos-functions/default.nix
+++ b/pkgs/test/nixos-functions/default.nix
@@ -11,23 +11,19 @@ To run this test:
  */
 { pkgs, lib, stdenv, ... }:
 
-lib.optionalAttrs stdenv.hostPlatform.isLinux (
-  pkgs.recurseIntoAttrs {
-
-    nixos-test = (pkgs.nixos {
-      boot.loader.grub.enable = false;
-      fileSystems."/".device = "/dev/null";
-    }).toplevel;
-
-    nixosTest-test = pkgs.nixosTest ({ lib, pkgs, ... }: {
-      name = "nixosTest-test";
-      machine = { pkgs, ... }: {
-        environment.systemPackages = [ pkgs.hello ];
-      };
-      testScript = ''
+lib.optionalAttrs stdenv.hostPlatform.isLinux ({
+  nixos-test = (pkgs.nixos {
+    boot.loader.grub.enable = false;
+    fileSystems."/".device = "/dev/null";
+  }).toplevel;
+
+  nixosTest-test = pkgs.nixosTest ({ lib, pkgs, ... }: {
+    name = "nixosTest-test";
+    machine = { pkgs, ... }: {
+      environment.systemPackages = [ pkgs.hello ];
+    };
+    testScript = ''
         $machine->succeed("hello");
-      '';
-    });
-
-  }
-)
+    '';
+  });
+})
