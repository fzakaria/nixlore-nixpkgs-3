From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] testdisk: pkgconfig belongs to nativeBuildInputs
Date: Sun, 29 Sep 2019 01:44:21 +0000
Message-ID: <69945.patch.bda58c465d57@nixpkgs.nixlore.dev>
In-Reply-To: <69945@nixpkgs.nixlore.dev>
References: <69945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69945/commits/bda58c465d570001635a98821ddece32b956ccaa
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/testdisk/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/system/testdisk/default.nix b/pkgs/tools/system/testdisk/default.nix
index c157c4a355fd..0e499e1fd7c2 100644
--- a/pkgs/tools/system/testdisk/default.nix
+++ b/pkgs/tools/system/testdisk/default.nix
@@ -31,7 +31,6 @@ assert enableQt -> qwt != null;
   buildInputs = [
     ncurses
     libuuid
-    pkgconfig
     libjpeg
     zlib
     libewf
@@ -40,6 +39,8 @@ assert enableQt -> qwt != null;
   ++ stdenv.lib.optional enableExtFs e2fsprogs
   ++ stdenv.lib.optional enableQt [ qtbase qttools qwt ];
 
+  nativeBuildInputs = [ pkgconfig ];
+
   NIX_CFLAGS_COMPILE="-Wno-unused";
 
   meta = with stdenv.lib; {
