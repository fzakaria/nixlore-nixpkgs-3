From: "Jason Felice" <jason.m.felice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gerbil: add wrapper to set GERBIL_HOME
Date: Fri, 06 Mar 2020 14:30:44 +0000
Message-ID: <81901.patch.c09a763644e1@nixpkgs.nixlore.dev>
In-Reply-To: <81901@nixpkgs.nixlore.dev>
References: <81901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81901/commits/c09a763644e1d8e54cbbfd6e96fefea4ed757d6d
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gerbil/build.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gerbil/build.nix b/pkgs/development/compilers/gerbil/build.nix
index 21c2936fa0f8..27756cb62c36 100644
--- a/pkgs/development/compilers/gerbil/build.nix
+++ b/pkgs/development/compilers/gerbil/build.nix
@@ -1,4 +1,4 @@
-{ stdenv, makeStaticLibraries,
+{ stdenv, makeStaticLibraries, makeWrapper,
   coreutils, rsync, bash,
   openssl, zlib, sqlite, libxml2, libyaml, libmysqlclient, lmdb, leveldb, postgresql,
   version, git-version, gambit, src }:
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   buildInputs_libraries = [ openssl zlib sqlite libxml2 libyaml libmysqlclient lmdb leveldb postgresql ];
   buildInputs_staticLibraries = map makeStaticLibraries buildInputs_libraries;
 
-  buildInputs = [ gambit rsync bash ]
+  buildInputs = [ gambit rsync bash makeWrapper ]
     ++ buildInputs_libraries ++ buildInputs_staticLibraries;
 
   NIX_CFLAGS_COMPILE = "-I${libmysqlclient}/include/mysql -L${libmysqlclient}/lib/mysql";
@@ -85,6 +85,11 @@ else
   exec ${gambit}/bin/gsi \$GSIOPTIONS \$GERBIL_HOME/lib/gxi-init "\$@"
 fi
 EOF
+
+    for exe in gxpkg gxprof gxtags; do
+      wrapProgram "$out/bin/$exe" --set-default GERBIL_HOME "$out"
+    done
+
     runHook postInstall
   '';
 
