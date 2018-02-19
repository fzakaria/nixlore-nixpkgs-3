From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sddm: minor refactoring, test both with and without plasma5
Date: Mon, 19 Feb 2018 15:47:02 +0000
Message-ID: <35184.patch.61ef66cbb21b@nixpkgs.nixlore.dev>
In-Reply-To: <35184@nixpkgs.nixlore.dev>
References: <35184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35184/commits/61ef66cbb21b464fa70882e37d7594d798d15681
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The former currently demonstrates a problem with SDDM + Plasma5,
which would be good to not regress on in the future.
(see #32577 for discussion, although it may end up being something else)
---
 nixos/tests/sddm.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/sddm.nix b/nixos/tests/sddm.nix
index 1ce2b8157842..79d3bdc364f7 100644
--- a/nixos/tests/sddm.nix
+++ b/nixos/tests/sddm.nix
@@ -5,18 +5,16 @@ with import ../lib/testing.nix { inherit system; };
 let
   inherit (pkgs) lib;
 
-  tests = {
-    default = {
-      name = "sddm";
+  mkLoginTest = suffix: extraMachineConfig: {
+      name = "sddm-${suffix}";
 
-      machine = { lib, ... }: {
+      machine = { lib, ... }: lib.recursiveUpdate {
         imports = [ ./common/user-account.nix ];
         services.xserver.enable = true;
         services.xserver.displayManager.sddm.enable = true;
         services.xserver.windowManager.default = "icewm";
         services.xserver.windowManager.icewm.enable = true;
-        services.xserver.desktopManager.default = "none";
-      };
+      } extraMachineConfig;
 
       enableOCR = true;
 
@@ -31,7 +29,11 @@ let
         $machine->succeed("xauth merge ~alice/.Xauthority");
         $machine->waitForWindow("^IceWM ");
       '';
-    };
+  };
+
+  tests = {
+    default = mkLoginTest "default" {};
+    plasma5 = mkLoginTest "with-plasma5" { services.xserver.desktopManager.plasma5.enable = true; };
 
     autoLogin = {
       name = "sddm-autologin";
