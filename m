From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xcwd: nitpicks
Date: Thu, 13 Jul 2017 00:31:18 +0000
Message-ID: <27345.patch.a31cf1a606ca@nixpkgs.nixlore.dev>
In-Reply-To: <27345@nixpkgs.nixlore.dev>
References: <27345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27345/commits/a31cf1a606cac6484220f431409245e6ef879a0e
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xcwd/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/X11/xcwd/default.nix b/pkgs/tools/X11/xcwd/default.nix
index 1a2704acad9a..98f8e8c65ac1 100644
--- a/pkgs/tools/X11/xcwd/default.nix
+++ b/pkgs/tools/X11/xcwd/default.nix
@@ -11,21 +11,21 @@ stdenv.mkDerivation rec {
     sha256  = "0lwfz6qg7fkiq86skp51vpav33yik22ps4dvr48asv3570skhlf9";
   };
 
-
   buildInputs = [ libX11 ];
 
   makeFlags = "prefix=$(out)";
 
   installPhase = ''
-    mkdir -p "$out/bin"
-    install xcwd "$out/bin"
+    install -D xcwd "$out/bin/xcwd"
   '';
 
-  meta = {
-    description = "A simple tool which print the current working directory of the currently focused window";
+  meta = with stdenv.lib; {
+    description = ''
+      A simple tool which print the current working directory of the currently focused window
+    '';
     homepage = https://github.com/schischi/xcwd;
-    maintainers = [ stdenv.lib.maintainers.grburst ];
-    license = stdenv.lib.licenses.bsd3;
-    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ maintainers.grburst ];
+    license = licenses.bsd3;
+    platforms = platforms.linux;
   };
 }
