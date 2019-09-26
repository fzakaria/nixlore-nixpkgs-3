From: "Michael Eden" <themichaeleden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] generic-extlinux-compatible: generate build-time and host-time extlinux builders
Date: Thu, 26 Sep 2019 16:00:56 +0000
Message-ID: <69548.patch.9b32e9fe3a37@nixpkgs.nixlore.dev>
In-Reply-To: <69548@nixpkgs.nixlore.dev>
References: <69548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69548/commits/9b32e9fe3a3713a2376fa604ebd4f62398f77875
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../loader/generic-extlinux-compatible/default.nix    | 11 +++++++++--
 .../extlinux-conf-builder.nix                         |  8 ++++----
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
index af39c7bb6841..9cfad09f7a33 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
@@ -8,7 +8,9 @@ let
 
   timeoutStr = if blCfg.timeout == null then "-1" else toString blCfg.timeout;
 
-  builder = import ./extlinux-conf-builder.nix { inherit pkgs; };
+  makeBuilder = pkgs: pkgs.callPackage ./extlinux-conf-builder.nix { };
+  builder = makeBuilder pkgs;
+  nativeBuilder = makeBuilder pkgs.buildPackages;
 in
 {
   options = {
@@ -38,7 +40,12 @@ in
   };
 
   config = mkIf cfg.enable {
-    system.build.installBootLoader = "${builder} -g ${toString cfg.configurationLimit} -t ${timeoutStr} -c";
+    system.build = let
+      makeInstaller = b: "${b} -g ${toString cfg.configurationLimit} -t ${timeoutStr} -c";
+    in {
+      installBootLoader = makeInstaller builder;
+      installBootLoaderNative = makeInstaller nativeBuilder;
+    };
     system.boot.loader.id = "generic-extlinux-compatible";
   };
 }
diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.nix
index 576a07c1d272..b805854a3c7e 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.nix
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.nix
@@ -1,8 +1,8 @@
-{ pkgs }:
+{ substituteAll, bash, coreutils, gnused, gnugrep }:
 
-pkgs.substituteAll {
+substituteAll {
   src = ./extlinux-conf-builder.sh;
   isExecutable = true;
-  path = [pkgs.coreutils pkgs.gnused pkgs.gnugrep];
-  inherit (pkgs) bash;
+  path = [coreutils gnused gnugrep];
+  inherit bash;
 }
