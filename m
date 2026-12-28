From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] spidermonkey_140: use finalAttrs.version
Date: Mon, 28 Dec 2026 15:59:32 +0000
Message-ID: <608549.patch.dd950ddc81bd@nixpkgs.nixlore.dev>
In-Reply-To: <608549@nixpkgs.nixlore.dev>
References: <608549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608549/commits/dd950ddc81bd908a37f1c0e49e779f35ebe399b7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes more sense if someone wants to use overrideAttrs.
---
 pkgs/development/interpreters/spidermonkey/common.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index 41433649ea9d..6b68a1b2df8e 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   src = fetchurl {
-    url = "mirror://mozilla/firefox/releases/${version}esr/source/firefox-${version}esr.source.tar.xz";
+    url = "mirror://mozilla/firefox/releases/${finalAttrs.version}esr/source/firefox-${finalAttrs.version}esr.source.tar.xz";
     inherit hash;
   };
 
@@ -167,22 +167,22 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Remove unnecessary static lib
   preFixup = ''
-    moveToOutput bin/js${lib.versions.major version}-config "$dev"
+    moveToOutput bin/js${lib.versions.major finalAttrs.version}-config "$dev"
     rm $out/lib/libjs_static.ajs
-    ln -s $out/bin/js${lib.versions.major version} $out/bin/js
+    ln -s $out/bin/js${lib.versions.major finalAttrs.version} $out/bin/js
   '';
 
   passthru = {
     tests.run = callPackage ./test.nix {
       spidermonkey = finalAttrs.finalPackage;
     };
-    updateScript = lib.getExe (callPackage ./update.nix { version = lib.versions.major version; });
+    updateScript = lib.getExe (callPackage ./update.nix { version = lib.versions.major finalAttrs.version; });
   };
 
   __structuredAttrs = true;
 
   meta = {
-    changelog = "https://www.firefox.com/en-US/firefox/${version}/releasenotes/";
+    changelog = "https://www.firefox.com/en-US/firefox/${finalAttrs.version}/releasenotes/";
     description = "Mozilla's JavaScript engine written in C/C++";
     homepage = "https://spidermonkey.dev/";
     license = lib.licenses.mpl20;
