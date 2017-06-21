From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] grantlee5: don't link plugins into $dev
Date: Wed, 21 Jun 2017 13:58:56 +0000
Message-ID: <26748.patch.0273b4ceb98e@nixpkgs.nixlore.dev>
In-Reply-To: <26748@nixpkgs.nixlore.dev>
References: <26748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26748/commits/0273b4ceb98e070f0f014f31f20bb1cc44ac90e8
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/grantlee/5/default.nix          | 21 +++++++------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/grantlee/5/default.nix b/pkgs/development/libraries/grantlee/5/default.nix
index 571ad98c38cc..6fae90a8d890 100644
--- a/pkgs/development/libraries/grantlee/5/default.nix
+++ b/pkgs/development/libraries/grantlee/5/default.nix
@@ -12,23 +12,18 @@ mkDerivation rec {
     name = "${name}.tar.gz";
   };
 
-  patches = copyPathsToStore (lib.readPathsFromFile ./. ./series);
-
   buildInputs = [ qtbase qtscript ];
   nativeBuildInputs = [ cmake ];
 
-  outputs = [ "out" "dev" "bin" ];
-  postInstall = ''
-    moveToOutput "$grantleePluginPrefix" "$bin"
-
-    # CMake checks that the provided libraries and plugins exist
-    # Link libraries into $dev to satisfy CMake
-    mkdir -p $dev/lib
-    find $out/lib -name '*.so.*' -exec ln -s \{\} $dev/lib \;
+  patches = copyPathsToStore (lib.readPathsFromFile ./. ./series);
 
-    # Link plugins into $dev to satisfy CMake
-    ln -s $bin/lib/grantlee $dev/lib
-  '';
+  outputs = [ "out" "dev" ];
+  postFixup =
+    # Disabuse CMake of the notion that libraries are in $dev
+    ''
+      sed -i $dev/lib/cmake/Grantlee5/GrantleeTargets-release.cmake \
+          -e "s|\''${_IMPORT_PREFIX}|$out|"
+    '';
 
   setupHook = ./setup-hook.sh;
 
