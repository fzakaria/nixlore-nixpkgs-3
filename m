From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] entt: enable checks and add pkg-config test
Date: Mon, 28 Dec 2026 00:56:02 +0000
Message-ID: <608285.patch.d7e8addde6d4@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/d7e8addde6d4cc101b4d4e9624eb28f2211eebe1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/en/entt/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/en/entt/package.nix b/pkgs/by-name/en/entt/package.nix
index 0a0dc9fd358d..ca1a9f34da78 100644
--- a/pkgs/by-name/en/entt/package.nix
+++ b/pkgs/by-name/en/entt/package.nix
@@ -3,6 +3,9 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  ctestCheckHook,
+  gtest,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,8 +26,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "ENTT_INSTALL" true)
+  ]
+  ++ lib.optionals finalAttrs.finalPackage.doCheck [
+    (lib.cmakeBool "ENTT_BUILD_TESTING" true)
+    (lib.cmakeBool "ENTT_FIND_GTEST_PACKAGE" true)
   ];
 
+  doCheck = true;
+  nativeCheckInputs = [ ctestCheckHook ];
+  checkInputs = [ gtest ];
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Header-only library for game programming and much more written in modern C++";
     homepage = "https://github.com/skypjack/entt";
@@ -32,5 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ iamanaws ];
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "entt" ];
   };
 })
