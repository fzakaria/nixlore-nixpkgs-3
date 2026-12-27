From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] entt: enable checks and add pkg-config test
Date: Sun, 27 Dec 2026 18:24:27 +0000
Message-ID: <608157.patch.d7e8addde6d4@nixpkgs.nixlore.dev>
In-Reply-To: <608157@nixpkgs.nixlore.dev>
References: <608157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608157/commits/d7e8addde6d4cc101b4d4e9624eb28f2211eebe1
X-GitHub-Login: iamanaws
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
