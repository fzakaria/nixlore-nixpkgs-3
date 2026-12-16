From: "RSKA3" <149681894+RSKA3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] speedcrunch: 0.12-unstable-2024-12-02 -> 1.2.0
Date: Wed, 16 Dec 2026 00:46:31 +0000
Message-ID: <603014.patch.9154ae3cf018@nixpkgs.nixlore.dev>
In-Reply-To: <603014@nixpkgs.nixlore.dev>
References: <603014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603014/commits/9154ae3cf0187a1b6a8b839f8a1e11bdcd788c46
X-GitHub-Login: RSKA3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216004631._HDr3V26auvDgI66WH00kxGI1-ArMhiWn3cK_3DnMYs@z>

The official repository of SpeedCrunch has moved from BitBucket to GitHub and can now be found at https://github.com/heldercorreia/speedcrunch.

I've dropped the Qt 6 patch, as upstream now includes the fixes.
---
 pkgs/by-name/sp/speedcrunch/package.nix | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/sp/speedcrunch/package.nix b/pkgs/by-name/sp/speedcrunch/package.nix
index 7d807a5fe2b4..228c44ba5b55 100644
--- a/pkgs/by-name/sp/speedcrunch/package.nix
+++ b/pkgs/by-name/sp/speedcrunch/package.nix
@@ -1,40 +1,39 @@
 {
   stdenv,
   lib,
-  fetchFromBitbucket,
+  fetchFromGitHub,
   cmake,
+  pkg-config,
   qt6,
+  libxcb,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "speedcrunch";
-  version = "0.12-unstable-2024-12-02";
+  version = "1.2.0";
 
-  src = fetchFromBitbucket {
+  src = fetchFromGitHub {
     owner = "heldercorreia";
     repo = "speedcrunch";
-    rev = "3c1b4c18ccb275eb2891f9d8ff36a9205c0f566b";
-    hash = "sha256-9/id5h+5aBntlcsEUGkyEzMJf7we7hMslnkqKDcbaNY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Dc/qZaBjyAf15Pg57Nb5gDYTnfdi4hpJJCvDkKhbJhk=";
   };
 
-  sourceRoot = "source/src";
-
-  patches = [
-    ./01-fix-qt6-build.patch
-  ];
-
   nativeBuildInputs = [
     cmake
+    pkg-config
     qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
     qt6.qtbase
     qt6.qttools
+    libxcb
   ];
 
   meta = {
     homepage = "https://speedcrunch.org";
+    changelog = "https://github.com/heldercorreia/speedcrunch/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.gpl2Plus;
     description = "High-precision scientific calculator";
     mainProgram = "speedcrunch";
@@ -53,4 +52,4 @@ stdenv.mkDerivation {
     inherit (qt6.qtbase.meta) platforms;
     broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})
