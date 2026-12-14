From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enchant_2: 2.6.9 -> 2.8.22, use github source, enable structuredAttrs
Date: Mon, 14 Dec 2026 11:57:20 +0000
Message-ID: <602295.patch.ffa754d040b5@nixpkgs.nixlore.dev>
In-Reply-To: <602295@nixpkgs.nixlore.dev>
References: <602295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602295/commits/ffa754d040b54d0174228669c062125da3cd7848
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enchant_2/package.nix | 30 ++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/en/enchant_2/package.nix b/pkgs/by-name/en/enchant_2/package.nix
index eb682080aab5..0268ada2e127 100644
--- a/pkgs/by-name/en/enchant_2/package.nix
+++ b/pkgs/by-name/en/enchant_2/package.nix
@@ -1,7 +1,14 @@
 {
   stdenv,
   lib,
-  fetchurl,
+  fetchFromGitHub,
+  autoconf,
+  automake,
+  gnulib,
+  m4,
+  vala,
+  gitMinimal,
+  libtool,
   aspell,
   groff,
   pkg-config,
@@ -25,21 +32,30 @@ assert withAppleSpell -> stdenv.hostPlatform.isDarwin;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "enchant";
-  version = "2.6.9";
+  version = "2.8.22";
 
   outputs = [
     "out"
     "dev"
   ];
 
-  src = fetchurl {
-    url = "https://github.com/rrthomas/enchant/releases/download/v${finalAttrs.version}/enchant-${finalAttrs.version}.tar.gz";
-    hash = "sha256-2aWhDcmzikOzoPoix27W67fgnrU1r/YpVK/NvUDv/2s=";
+  src = fetchFromGitHub {
+    owner = "rrthomas";
+    repo = "enchant";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3u24aaXNbPBRp1+ShRpHJFo+f96rxHZRVzvf8pB6g7w=";
   };
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+    m4
+    vala
+    gitMinimal
     groff
     pkg-config
   ];
@@ -84,6 +100,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.withFeature withAppleSpell "applespell")
   ];
 
+  preConfigure = ''
+    LIBTOOLIZE=libtoolize ./bootstrap --no-git --gnulib-srcdir=${gnulib}
+  '';
+
   meta = {
     description = "Generic spell checking library";
     homepage = "https://rrthomas.github.io/enchant/";
