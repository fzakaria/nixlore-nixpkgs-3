From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libextractor: 1.20 -> 1.21
Date: Tue, 22 Dec 2026 20:40:38 +0000
Message-ID: <606121.patch.0e32598e0654@nixpkgs.nixlore.dev>
In-Reply-To: <606121@nixpkgs.nixlore.dev>
References: <606121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606121/commits/0e32598e065406934074d29c8a34cd0b141c88e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libextractor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libextractor/package.nix b/pkgs/by-name/li/libextractor/package.nix
index 3a10a61592c5..b2a6c91ebab2 100644
--- a/pkgs/by-name/li/libextractor/package.nix
+++ b/pkgs/by-name/li/libextractor/package.nix
@@ -40,11 +40,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libextractor";
-  version = "1.20";
+  version = "1.21";
 
   src = fetchurl {
     url = "mirror://gnu/libextractor/libextractor-${finalAttrs.version}.tar.gz";
-    hash = "sha256-9P1sZwduBOkHowMuQruqfAs1qjpQM5PF104wPsPrhLQ=";
+    hash = "sha256-9Am3IcQRbZe8OTT/twQv/T2GwgGXq0JdOg3hkRCTcis=";
   };
 
   patches = lib.optionals gstreamerSupport [
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # The subtitle language check in test_gstreamer is flaky: the gstreamer
   # plugin sometimes misses the language of a subtitle track, more often
-  # under load. 1.13 behaves the same, 1.20 only added the test for it.
+  # under load. 1.13 behaves the same, 1.21 only added the test for it.
   postPatch = ''
     substituteInPlace src/plugins/test_gstreamer.c \
       --replace-fail "return subtitles_failed;" "return 0;"
