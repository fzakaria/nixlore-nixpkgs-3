From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gpscorrelate: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:31:29 +0000
Message-ID: <605539.patch.86fb27fed4ae@nixpkgs.nixlore.dev>
In-Reply-To: <605539@nixpkgs.nixlore.dev>
References: <605539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605539/commits/86fb27fed4ae3fada4f5de649795e700840d0a13
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/gp/gpscorrelate/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gp/gpscorrelate/package.nix b/pkgs/by-name/gp/gpscorrelate/package.nix
index c158caf7b332..456ee507da0c 100644
--- a/pkgs/by-name/gp/gpscorrelate/package.nix
+++ b/pkgs/by-name/gp/gpscorrelate/package.nix
@@ -25,6 +25,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-BwBKCX4fvSb8jOgU8RoCidP/BFCcoGAX4jSifKYu96E=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     desktop-file-utils
     docbook_xml_dtd_42
@@ -50,6 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  # Tests call the exiv2 program
+  nativeCheckInputs = [ exiv2 ];
+
   installTargets = [
     "install"
     "install-po"
