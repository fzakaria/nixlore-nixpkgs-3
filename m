From: "Eleina Mironia" <ellie@eleina.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] base16-schemes: use stdenvNoCC, enable structuredAttrs, skip configure/build/fixup phases
Date: Tue, 29 Dec 2026 22:33:15 +0000
Message-ID: <609179.patch.8e280922be34@nixpkgs.nixlore.dev>
In-Reply-To: <609179@nixpkgs.nixlore.dev>
References: <609179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609179/commits/8e280922be34b424593f37d1b2e43d7e6aea2902
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/base16-schemes/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/base16-schemes/package.nix b/pkgs/by-name/ba/base16-schemes/package.nix
index 5c4bddfc5c40..19fb2f1089ec 100644
--- a/pkgs/by-name/ba/base16-schemes/package.nix
+++ b/pkgs/by-name/ba/base16-schemes/package.nix
@@ -1,9 +1,10 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
 }:
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
   pname = "base16-schemes";
   version = "0-unstable-2026-11-30";
 
@@ -14,6 +15,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-aN2/dKjE+lLJN/2z+igmUU17+df9ayfnqeqQqQsw80E=";
   };
 
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
   installPhase = ''
     runHook preInstall
 
