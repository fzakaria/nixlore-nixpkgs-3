From: "Song Wenwu" <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webkitgtk: fix build by patchShebangs /Tools/gtk/generate-feature-defines-files
Date: Thu, 05 Dec 2013 15:32:57 +0000
Message-ID: <1332.patch.fd5a62e65895@nixpkgs.nixlore.dev>
In-Reply-To: <1332@nixpkgs.nixlore.dev>
References: <1332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1332/commits/fd5a62e6589574ed1b7360304829974fb0c53ad8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/webkitgtk/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 7fab8b5fb911..748299fc7fcb 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation rec {
   patches = [ ./webcore-svg-libxml-cflags.patch ];
 
   prePatch = ''
+    patchShebangs Tools/gtk
+
     for i in $(find . -name '*.p[l|m]'); do
       sed -e 's@/usr/bin/gcc@gcc@' -i $i
     done
@@ -48,5 +50,5 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [ gtk3 libsoup ];
 
-  #enableParallelBuilding = true; # build problems on Hydra
+  enableParallelBuilding = true;
 }
