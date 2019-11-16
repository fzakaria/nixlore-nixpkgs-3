From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] quickjs: 2019-07-09 -> 2019-10-27
Date: Sat, 16 Nov 2019 19:24:46 +0000
Message-ID: <73515.patch.91182f6e2ea9@nixpkgs.nixlore.dev>
In-Reply-To: <73515@nixpkgs.nixlore.dev>
References: <73515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73515/commits/91182f6e2ea9c49c2a40d6e25b3059202e6a387a
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/quickjs/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/quickjs/default.nix b/pkgs/development/interpreters/quickjs/default.nix
index 93673fc8faf8..d699de712420 100644
--- a/pkgs/development/interpreters/quickjs/default.nix
+++ b/pkgs/development/interpreters/quickjs/default.nix
@@ -2,24 +2,20 @@
 
 stdenv.mkDerivation rec {
   pname = "quickjs";
-  version = "2019-07-09";
+  version = "2019-10-27";
 
   src = fetchurl {
     url = "https://bellard.org/${pname}/${pname}-${version}.tar.xz";
-    sha256 = "0r6mgh0m85c11y8ah5iphzpw518br0hi36f92mgdg2iivpciq31m";
+    sha256 = "0xm16ja3c0k80jy0xkx0f40r44v2lgx2si4dnaw2w7c5nx7cmkai";
   };
 
-  postPatch = ''
-    sed -e "s/^CONFIG_M32=y/#&/" -i Makefile
-  '';
-
   makeFlags = [ "prefix=${placeholder ''out''}" ];
   enableParallelBuilding = true;
 
   meta = with stdenv.lib; {
     description = "A small and embeddable Javascript engine";
-    homepage = https://bellard.org/quickjs/;
-    maintainers = [ maintainers.stesie ];
+    homepage = "https://bellard.org/quickjs/";
+    maintainers = with maintainers; [ stesie ivan ];
     platforms = platforms.linux;
     license = licenses.mit;
   };
