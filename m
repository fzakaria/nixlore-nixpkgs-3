From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proj: 9.9.0 -> 9.9.1
Date: Wed, 16 Dec 2026 17:00:08 +0000
Message-ID: <603274.patch.741cd3adbb43@nixpkgs.nixlore.dev>
In-Reply-To: <603274@nixpkgs.nixlore.dev>
References: <603274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603274/commits/741cd3adbb43aef772cc7fad8cd9639d3f98c645
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OSGeo/PROJ/compare/9.9.0...9.9.1

Changelog: https://github.com/OSGeo/PROJ/blob/9.9.1/NEWS.md
---
 pkgs/by-name/pr/proj/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pr/proj/package.nix b/pkgs/by-name/pr/proj/package.nix
index 326f2c579c16..f8b5f1c1b2c6 100644
--- a/pkgs/by-name/pr/proj/package.nix
+++ b/pkgs/by-name/pr/proj/package.nix
@@ -14,12 +14,11 @@
   python3,
   cacert,
   writableTmpDirAsHomeHook,
-  fetchpatch2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "proj";
-  version = "9.9.0";
+  version = "9.9.1";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -27,20 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "OSGeo";
     repo = "PROJ";
     tag = finalAttrs.version;
-    hash = "sha256-3WJCqH+8MCs/UOmnCqIehLEnkoLCBRCReO05UP2A02A=";
+    hash = "sha256-BQz6oJtmtJ2r2GQCutK/OZgeOqeQHDslmWgnDHHHCaY=";
   };
 
   patches = [
     # https://github.com/OSGeo/PROJ/pull/3252
     ./only-add-curl-for-static-builds.patch
-
-    # Unbreak mapnik
-    (fetchpatch2 {
-      name = "fix_issue_with_target_compile_features.patch";
-      # https://github.com/OSGeo/PROJ/pull/4863
-      url = "https://github.com/OSGeo/PROJ/commit/7ea0fd3ba479845464b34ccf5265b8e6d055cde5.patch?full_index=1";
-      hash = "sha256-IIe0T1/8Jv7tvhUupFn46PaFi7zggAT79EC55cmxHSs=";
-    })
   ];
 
   outputs = [
