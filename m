From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] experimental/haxe
Date: Thu, 06 Feb 2014 21:50:25 +0000
Message-ID: <1695.patch.029e7d4ff889@nixpkgs.nixlore.dev>
In-Reply-To: <1695@nixpkgs.nixlore.dev>
References: <1695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1695/commits/029e7d4ff88939463ae3f0afd617c7ac2ebae724
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my haxe updates

Signed-off-by: Marc Weber <marco-oweber@gmx.de>
---
 pkgs/development/compilers/neko/default.nix | 65 ++++++++++++++++-----
 pkgs/top-level/all-packages.nix             |  2 +-
 2 files changed, 53 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/compilers/neko/default.nix b/pkgs/development/compilers/neko/default.nix
index 0321ae1f60ab..2fbca5e5aab7 100644
--- a/pkgs/development/compilers/neko/default.nix
+++ b/pkgs/development/compilers/neko/default.nix
@@ -1,17 +1,55 @@
-{ stdenv, fetchurl, boehmgc, zlib, sqlite, pcre }:
+{ stdenv, fetchurl, boehmgc, zlib, sqlite, pcre, versionedDerivation
+, apache, apr, aprutil
+, version ? "2.0.0"
+}:
 
-stdenv.mkDerivation rec {
-  name = "neko-${version}";
-  version = "2.0.0";
+let
+  m = list: stdenv.lib.concatStringsSep "," (map (x: "$hash(\"${x}\")") list);
+
+  # yes - this should be built "on its own" (to be improved)
+  apacheModules = stdenv.lib.optionals (apache != null) ["mod_tora2" "mod_neko2"];
+in
+
+versionedDerivation  "neko" version {
+
+  "git" = rec {
+    # REGION AUTO UPDATE: { name="neko"; type="git"; url="https://github.com/HaxeFoundation/neko.git"; groups = "haxe_group"; }
+    src = (fetchurl { url = "http://mawercer.de/~nix/repos/neko-git-0c5d3.tar.bz2"; sha256 = "aac7aee410f7edeb840777c9c73bacda07c7d4f262f455e3af0444b295c73605"; });
+    name = "neko-git-0c5d3";
+    # END
+
+    modules_to_build = m (["mysql5" "regexp" "zlib" "sqlite"] ++ apacheModules);
+  };
 
-  src = fetchurl {
-    url = "http://nekovm.org/_media/neko-${version}.tar.gz";
-    sha256 = "1lcm1ahbklfpd5lnqjwmvyj2vr85jbq57hszk5jgq0x6yx6p3927";
+  "2.0.0" = rec {
+    version = "2.0.0";
+    # mod_neko, mod_tora for apache 1.34
+    # mod_neko2, mod_tora2 for apache 2.2x
+
+    src = fetchurl {
+      url = "http://nekovm.org/_media/neko-2.0.0.tar.gz";
+      sha256 = "1lcm1ahbklfpd5lnqjwmvyj2vr85jbq57hszk5jgq0x6yx6p3927";
+    };
+    # available: mod_neko mod_neko2 mysql mysql5 regexp zlib sqlite ui mod_tora mod_tora2
+    # to be tested (important): "mysql5" "mod_tora" "sqlite"
+    modules_to_build = m (["mysql5" "regexp" "zlib" "sqlite"] ++ apacheModules);
   };
 
+} (rec {
+
+  name = "neko-${version}";
+
+  enableParalellBuilding = true;
+
+  NIX_CFLAGS_COMPILE="-I${apr}/include/apr-1 -I${aprutil}/include/apr-1";
+
   prePatch = with stdenv.lib; let
     libs = concatStringsSep "," (map (lib: "\"${lib}/include\"") buildInputs);
-  in ''
+  in
+    # [1] make loop_include return dummy path -I gets added by NIX_CFLAGS_COMPILE anyway
+    # In the nixos and httpd.h / apr.h case there might be multiple directories
+    # to be returned which install.neko doesn't support
+    ''
     sed -i -e '/^search_includes/,/^}/c \
       search_includes = function(_) { return $array(${libs}) }
     ' src/tools/install.neko
@@ -20,14 +58,15 @@ stdenv.mkDerivation rec {
     # temporarily, fixed in 1.8.3
     sed -i -e 's/^#if defined(_64BITS)/& || defined(__x86_64__)/' vm/neko.h
 
-    for disabled_mod in mod_neko{,2} mod_tora{,2} mysql ui; do
-      sed -i -e '/^libs/,/^}/{/^\s*'"$disabled_mod"'\s*=>/,/^\s*}/d}' \
+    # only build the libs we want [1]
+    sed -i \
+        -e "s@var liblist = \$objfields(libs);@var liblist = \$array(''${modules_to_build});@" \
+        -e "s@\\(loop_include = function(data,i,incl) {\\)@\1 return \"does-not-exist\";@" \
         src/tools/install.neko
-    done
   '';
 
   makeFlags = "INSTALL_PREFIX=$(out)";
-  buildInputs = [ boehmgc zlib sqlite pcre ];
+  buildInputs = [ boehmgc zlib sqlite pcre apache apr aprutil];
   dontStrip = true;
 
   preInstall = ''
@@ -41,4 +80,4 @@ stdenv.mkDerivation rec {
     maintainers = [ stdenv.lib.maintainers.marcweber ];
     platforms = stdenv.lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bbae9a7946e7..bdaed5df948e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2823,7 +2823,7 @@ let
 
   mozart = callPackage ../development/compilers/mozart { };
 
-  neko = callPackage ../development/compilers/neko { };
+  neko = callPackage ../development/compilers/neko { apache = apacheHttpd; };
 
   nasm = callPackage ../development/compilers/nasm { };
 
