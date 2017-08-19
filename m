From: "Marko Poikonen" <marko@poikonen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libraw: 0.17.2 -> 0.18.2
Date: Sat, 19 Aug 2017 09:36:05 +0000
Message-ID: <28395.patch.0e9d20efab36@nixpkgs.nixlore.dev>
In-Reply-To: <28395@nixpkgs.nixlore.dev>
References: <28395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28395/commits/0e9d20efab364fbbaf9e4b6a29e04e911f52f7f7
X-GitHub-Login: MtP76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libraw/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/libraw/default.nix b/pkgs/development/libraries/libraw/default.nix
index 63a6b697eb20..351f839553be 100644
--- a/pkgs/development/libraries/libraw/default.nix
+++ b/pkgs/development/libraries/libraw/default.nix
@@ -2,20 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "libraw-${version}";
-  version = "0.17.2";
+  version = "0.18.2";
 
   src = fetchurl {
     url = "http://www.libraw.org/data/LibRaw-${version}.tar.gz";
-    sha256 = "0p6imxpsfn82i0i9w27fnzq6q6gwzvb9f7sygqqakv36fqnc9c4j";
+    sha256 = "1imby9x88pjx4ad1frdi3bfb8dw90ccyj5pb6w3i6i0iijrnndnf";
   };
 
-  patches =
-    [ (fetchurl {
-        url = https://anonscm.debian.org/cgit/pkg-phototools/libraw.git/plain/debian/patches/0001-Fix_gcc6_narrowing_conversion.patch?id=d890937aaca6359df45a66b35e547c94ca564823;
-        sha256 = "1lcg5l0wmwiyzhhm67c1c7hy8py6ihxfmicnhrwpi3i6f16vq29w";
-      })
-    ];
-
   outputs = [ "out" "lib" "dev" "doc" ];
 
   buildInputs = [ jasper ];
