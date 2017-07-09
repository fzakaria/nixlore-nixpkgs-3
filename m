From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ezstream: pkgconfig belongs to nativeBuildInput
Date: Sun, 09 Jul 2017 14:54:36 +0000
Message-ID: <27259.patch.f35e30bf201a@nixpkgs.nixlore.dev>
In-Reply-To: <27259@nixpkgs.nixlore.dev>
References: <27259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27259/commits/f35e30bf201a3edd0a796ca7683f3c607736e392
X-GitHub-Login: barrucadu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/ezstream/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/audio/ezstream/default.nix b/pkgs/tools/audio/ezstream/default.nix
index 96d6b9d686c6..6524bedf9392 100644
--- a/pkgs/tools/audio/ezstream/default.nix
+++ b/pkgs/tools/audio/ezstream/default.nix
@@ -9,11 +9,12 @@ stdenv.mkDerivation rec {
     sha256 = "f86eb8163b470c3acbc182b42406f08313f85187bd9017afb8b79b02f03635c9";
   };
 
-  buildInputs = [ libiconv libshout taglib libxml2 pkgconfig ];
+  buildInputs = [ libiconv libshout taglib libxml2 ];
+  nativeBuildInputs = [ pkgconfig ];
 
   doCheck = true;
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "A command line source client for Icecast media streaming servers";
     longDescription = ''
       Ezstream is a command line source client for Icecast media
@@ -25,8 +26,8 @@ stdenv.mkDerivation rec {
       very little CPU resources.
     '';
     homepage = http://icecast.org/ezstream/;
-    license = stdenv.lib.licenses.gpl2;
-    maintainers = [ stdenv.lib.maintainers.barrucadu ];
-    platforms = stdenv.lib.platforms.all;
+    license = licenses.gpl2;
+    maintainers = [ maintainers.barrucadu ];
+    platforms = platforms.all;
   };
 }
