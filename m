From: "codyopel" <codyopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtmpdump: fix clang support
Date: Fri, 03 Apr 2015 17:56:20 +0000
Message-ID: <7157.patch.1d8c7aa9edd0@nixpkgs.nixlore.dev>
In-Reply-To: <7157@nixpkgs.nixlore.dev>
References: <7157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7157/commits/1d8c7aa9edd09b4c41e7219f7e3cabffdd4250ed
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/video/rtmpdump/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/video/rtmpdump/default.nix b/pkgs/tools/video/rtmpdump/default.nix
index 7a27f2ee1f91..55240be19a44 100644
--- a/pkgs/tools/video/rtmpdump/default.nix
+++ b/pkgs/tools/video/rtmpdump/default.nix
@@ -23,7 +23,8 @@ stdenv.mkDerivation rec {
   makeFlags = [ ''prefix=$(out)'' ]
     ++ optional gnutlsSupport "CRYPTO=GNUTLS"
     ++ optional opensslSupport "CRYPTO=OPENSSL"
-    ++ optional stdenv.isDarwin "CC=clang SYS=darwin";
+    ++ optional stdenv.isDarwin "SYS=darwin"
+    ++ optional (stdenv.cc.cc.isClang or false) "CC=clang";
 
   buildInputs = [ zlib ]
     ++ optional gnutlsSupport gnutls
