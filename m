From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/48] netdata: migrate to fetchGoModules
Date: Mon, 07 Dec 2026 12:51:12 +0000
Message-ID: <598753.patch.e3060d1b6d5f@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/e3060d1b6d5f78837f4fd5e9b9fe27f5d9a91f3b
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/tools/system/netdata/default.nix | 64 +++++++--------------------
 pkgs/top-level/all-packages.nix       |  1 -
 2 files changed, 16 insertions(+), 49 deletions(-)

diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index d616e84ae1c2..d5333eab5496 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -1,7 +1,6 @@
 {
   bash,
   bison,
-  buildGoModule,
   cargo,
   cmake,
   corrosion,
@@ -9,6 +8,7 @@
   curl,
   dlib,
   fetchFromGitHub,
+  fetchGoModules,
   fetchzip,
   flex,
   freeipmi,
@@ -291,53 +291,21 @@ stdenv.mkDerivation (
     enableParallelBuilding = true;
 
     passthru = {
-      nd-mcp =
-        (buildGoModule {
-          pname = "${finalAttrs.pname}-nd-mcp";
-          inherit (finalAttrs) version src;
-
-          sourceRoot = "${finalAttrs.src.name}/src/web/mcp/bridges/stdio-golang";
-
-          vendorHash = "sha256-jyCTp52Dc2IuRwzGT+sHFljO30oqAMfe3xVdEpV+R2c=";
-          proxyVendor = true;
-          doCheck = false;
-
-          subPackages = [ "." ];
-
-          ldflags = [
-            "-s"
-            "-w"
-          ];
-
-          meta = finalAttrs.meta // {
-            description = "Netdata Model Context Protocol (MCP) Integration";
-            license = lib.licenses.gpl3Only;
-          };
-        }).goModules;
-
-      netdata-go-modules =
-        (buildGoModule {
-          pname = "${finalAttrs.pname}-go-plugins";
-          inherit (finalAttrs) version src;
-
-          sourceRoot = "${finalAttrs.src.name}/src/go/plugin/go.d";
-
-          vendorHash = "sha256-TnPESR5++21k6cUsBTmDkUj069/phwoLDvPI7fbgJR4=";
-          proxyVendor = true;
-          doCheck = false;
-
-          ldflags = [
-            "-s"
-            "-w"
-            "-X main.version=${finalAttrs.version}"
-          ];
-
-          meta = finalAttrs.meta // {
-            description = "Netdata orchestrator for data collection modules written in Go";
-            mainProgram = "godplugin";
-            license = lib.licenses.gpl3Only;
-          };
-        }).goModules;
+      nd-mcp = fetchGoModules {
+        pname = "${finalAttrs.pname}-nd-mcp";
+        inherit (finalAttrs) version src;
+        sourceRoot = "${finalAttrs.src.name}/src/web/mcp/bridges/stdio-golang";
+        hash = "sha256-jyCTp52Dc2IuRwzGT+sHFljO30oqAMfe3xVdEpV+R2c=";
+        proxyVendor = true;
+      };
+
+      netdata-go-modules = fetchGoModules {
+        pname = "${finalAttrs.pname}-go-plugins";
+        inherit (finalAttrs) version src;
+        sourceRoot = "${finalAttrs.src.name}/src/go/plugin/go.d";
+        hash = "sha256-TnPESR5++21k6cUsBTmDkUj069/phwoLDvPI7fbgJR4=";
+        proxyVendor = true;
+      };
 
       inherit
         withIpmi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8cfafd082cf0..98e63021df2a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2104,7 +2104,6 @@ with pkgs;
 
   netdata = callPackage ../tools/system/netdata {
     go = go_1_27;
-    buildGoModule = buildGo127Module;
   };
   netdataCloud = netdata.override {
     withCloudUi = true;
