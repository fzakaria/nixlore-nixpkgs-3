From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peertube: 8.3.2 -> 9.0.0
Date: Wed, 16 Dec 2026 19:38:01 +0000
Message-ID: <603375.patch.a8a3dbde5ac8@nixpkgs.nixlore.dev>
In-Reply-To: <603375@nixpkgs.nixlore.dev>
References: <603375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603375/commits/a8a3dbde5ac827056f0c1f34b81cf35671e8218f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Chocobozzz/PeerTube/blob/v9.0.0/CHANGELOG.md
Diff: https://github.com/Chocobozzz/PeerTube/compare/v8.3.2...v9.0.0
(cherry picked from commit 9cc603ea041f9872e8302b2426bd32066e0773d8)
---
 pkgs/by-name/pe/peertube/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pe/peertube/package.nix b/pkgs/by-name/pe/peertube/package.nix
index c2dbe30d95e2..df2874c31e49 100644
--- a/pkgs/by-name/pe/peertube/package.nix
+++ b/pkgs/by-name/pe/peertube/package.nix
@@ -11,7 +11,7 @@
   fd,
   jq,
   pnpmConfigHook,
-  pnpm_10,
+  pnpm_12,
   which,
 
   # runtime
@@ -22,7 +22,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "peertube";
-  version = "8.3.2";
+  version = "9.0.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Chocobozzz";
     repo = "PeerTube";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x41ngH8fiuMm0xG/YP+qRQRWJ9bGd5vFae6aoK3j6qk=";
+    hash = "sha256-P/JrSSCt8Am8dHYxzFjJdfuuEgke3+4Vx2ON1YCipYE=";
   };
 
   outputs = [
@@ -42,9 +42,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_10;
-    fetcherVersion = 3;
-    hash = "sha256-nGmDbJ+2ChGccC5cGJuG/Cbc/QVqH0t0S9/M/hbGY8A=";
+    pnpm = pnpm_12;
+    fetcherVersion = 5;
+    hash = "sha256-e+e8YCgxqbi+ip7qFdSEYugNkLUUsIQcD6Rtid3hjng=";
   };
 
   nativeBuildInputs = [
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     fd
     jq
     pnpmConfigHook
-    pnpm_10
+    pnpm_12
     nodejs_24
     which
   ];
