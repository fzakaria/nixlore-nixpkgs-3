From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openvino: add {pkg,cmake}ConfigModules and tests
Date: Wed, 30 Dec 2026 11:43:51 +0000
Message-ID: <609400.patch.ec9d0027e5fd@nixpkgs.nixlore.dev>
In-Reply-To: <609400@nixpkgs.nixlore.dev>
References: <609400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609400/commits/ec9d0027e5fd608083dbca05cff42b35a357b055
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvino/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index d54f9b4e1ca9..03985d56bfe5 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -27,6 +27,9 @@
   snappy,
   onetbb,
   cudaPackages,
+
+  # passthru
+  testers,
 }:
 
 let
@@ -187,6 +190,15 @@ stdenv.mkDerivation (finalAttrs: {
     stdenv.cc.cc
   ];
 
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
   __structuredAttrs = true;
 
   meta = {
@@ -204,5 +216,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ lib.maintainers.ryan4yin ];
     platforms = lib.platforms.all;
     broken = stdenv.hostPlatform.isDarwin; # Cannot find macos sdk
+    pkgConfigModules = [ "openvino" ];
+    cmakeConfigModules = [ "OpenVINO" ];
   };
 })
