From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] restorecond: 3.11 -> 3.12.1
Date: Thu, 24 Dec 2026 03:41:40 +0000
Message-ID: <606769.patch.061ee3730c20@nixpkgs.nixlore.dev>
In-Reply-To: <606769@nixpkgs.nixlore.dev>
References: <606769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606769/commits/061ee3730c20d4ca44408b7e36c6a0e004c32e7e
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d2cae9fdfc74b2d3deb846b4ba9c79829e4247c7)
---
 pkgs/by-name/re/restorecond/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/restorecond/package.nix b/pkgs/by-name/re/restorecond/package.nix
index a0e2f9176242..486530133bfa 100644
--- a/pkgs/by-name/re/restorecond/package.nix
+++ b/pkgs/by-name/re/restorecond/package.nix
@@ -11,14 +11,14 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "restorecond";
   # Note: The version here should be kept in sync with `libselinux` and `libsepol`
-  version = "3.11";
+  version = "3.12.1";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
-    url = "${libsepol.se_url}/${finalAttrs.version}/restorecond-${finalAttrs.version}.tar.gz";
-    hash = "sha256-9AzlJG1CdGsi2+NjxDxuvSjQUbVo5MBtLewcS4qHpco=";
+    url = "${libsepol.se_url}/v${finalAttrs.version}/restorecond-${finalAttrs.version}.tar.gz";
+    hash = "sha256-/t0202f+Jrh4YpYKQOQ58NPo8So8HqJKaQM9Y2zHUcE=";
   };
 
   nativeBuildInputs = [
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postFixup = ''
     substituteInPlace $out/lib/systemd/*/* \
-      --replace-warn /usr/sbin $out/bin
+      --replace-fail /usr/sbin $out/bin
   '';
 
   meta = {
