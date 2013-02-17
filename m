From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] file: bump from 5.04 to 5.12
Date: Sun, 17 Feb 2013 13:17:59 +0000
Message-ID: <320.patch.fe3cdf3319ef@nixpkgs.nixlore.dev>
In-Reply-To: <320@nixpkgs.nixlore.dev>
References: <320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320/commits/fe3cdf3319ef2273a7b5e8f7b575f943f85bae3b
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also:
 * correct the homepage URL
 * use 'rec' so that we can refer to the 'name' attribute inside the
   expression (less duplication).
 * don't use the pkgs.fedoraproject.org URL, because it doesn't have
   file-5.12.tar.gz
---
 pkgs/tools/misc/file/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
index 38fb0b78cb13..35532313701f 100644
--- a/pkgs/tools/misc/file/default.nix
+++ b/pkgs/tools/misc/file/default.nix
@@ -1,18 +1,15 @@
 {stdenv, fetchurl}:
  
-stdenv.mkDerivation {
-  name = "file-5.04";
+stdenv.mkDerivation rec {
+  name = "file-5.12";
 
   src = fetchurl {
-    urls = [
-      ftp://ftp.astron.com/pub/file/file-5.04.tar.gz
-      http://pkgs.fedoraproject.org/repo/pkgs/file/file-5.04.tar.gz/accade81ff1cc774904b47c72c8aeea0/file-5.04.tar.gz
-    ];
-    sha256 = "0316lj3jxmp2g8azv0iykmmwjsnjanq93bklccwb6k77jiwnx7jc";
+    url = "ftp://ftp.astron.com/pub/file/${name}.tar.gz";
+    sha256 = "08ix4xrvan0k80n0l5lqfmc4azjv5lyhvhwdxny4r09j5smhv78r";
   };
 
   meta = {
     description = "A program that shows the type of files";
-    homepage = ftp://ftp.astron.com/pub/file;
+    homepage = http://www.darwinsys.com/file/;
   };
 }
