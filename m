From: "Spencer Whitt" <sw@swhitt.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtmpdump: build on Darwin
Date: Fri, 03 Apr 2015 17:26:17 +0000
Message-ID: <7155.patch.a511157233d5@nixpkgs.nixlore.dev>
In-Reply-To: <7155@nixpkgs.nixlore.dev>
References: <7155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7155/commits/a511157233d503dc307f32985e396981bf7cc417
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/video/rtmpdump/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/video/rtmpdump/default.nix b/pkgs/tools/video/rtmpdump/default.nix
index b64bedd720cd..7a27f2ee1f91 100644
--- a/pkgs/tools/video/rtmpdump/default.nix
+++ b/pkgs/tools/video/rtmpdump/default.nix
@@ -22,7 +22,8 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ ''prefix=$(out)'' ]
     ++ optional gnutlsSupport "CRYPTO=GNUTLS"
-    ++ optional opensslSupport "CRYPTO=OPENSSL";
+    ++ optional opensslSupport "CRYPTO=OPENSSL"
+    ++ optional stdenv.isDarwin "CC=clang SYS=darwin";
 
   buildInputs = [ zlib ]
     ++ optional gnutlsSupport gnutls
@@ -32,7 +33,7 @@ stdenv.mkDerivation rec {
     description = "Toolkit for RTMP streams";
     homepage    = http://rtmpdump.mplayerhq.hu/;
     license     = licenses.gpl2;
-    platforms   = platforms.linux;
+    platforms   = platforms.unix;
     maintainers = with maintainers; [ codyopel viric ];
   };
 }
