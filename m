From: "codyopel" <codyopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faad2: refactor and add drm optional
Date: Sun, 08 Feb 2015 21:09:52 +0000
Message-ID: <6241.patch.18fbca33bb02@nixpkgs.nixlore.dev>
In-Reply-To: <6241@nixpkgs.nixlore.dev>
References: <6241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6241/commits/18fbca33bb02366ef318252d9d1c0ac511b10b3c
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/faad2/default.nix | 21 ++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/faad2/default.nix b/pkgs/development/libraries/faad2/default.nix
index 99177578c779..865bedf09ba2 100644
--- a/pkgs/development/libraries/faad2/default.nix
+++ b/pkgs/development/libraries/faad2/default.nix
@@ -1,16 +1,25 @@
-{stdenv, fetchurl}:
+{stdenv, fetchurl
+, drmSupport ? false # Digital Radio Mondiale
+}:
 
-stdenv.mkDerivation {
-  name = "faad2-2.7";
+with stdenv.lib;
+stdenv.mkDerivation rec {
+  name = "faad2-${version}";
+  version = "2.7";
 
   src = fetchurl {
-    url = mirror://sourceforge/faac/faad2-2.7.tar.bz2;
+    url = "mirror://sourceforge/faac/${name}.tar.bz2";
     sha256 = "1db37ydb6mxhshbayvirm5vz6j361bjim4nkpwjyhmy4ddfinmhl";
   };
 
+  configureFlags = []
+    ++ optional drmSupport "--with-drm";
+
   meta = {
     description = "An open source MPEG-4 and MPEG-2 AAC decoder";
-    homepage = http://www.audiocoding.com/faad2.html;
-    license = stdenv.lib.licenses.gpl2;
+    homepage    = http://www.audiocoding.com/faad2.html;
+    license     = licenses.gpl2;
+    maintainers = with maintainers; [ codyopel ];
+    platforms   = platforms.all;
   };
 }
