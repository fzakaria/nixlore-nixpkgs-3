From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] treewide: clean up file32 hacks also
Date: Sun, 25 Oct 2026 06:38:02 +0000
Message-ID: <578642.patch.27c142de7610@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/27c142de761031a949c0b83ed2ee89a7e750a32b
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025063802.VWvUKU2yGngXVhHaIn73j88S3Z-fLYSmwga0qGz2LyU@z>

---
 pkgs/by-name/au/autogen/package.nix            | 1 -
 pkgs/by-name/bo/bozohttpd/package.nix          | 4 ----
 pkgs/by-name/ex/exiv2/package.nix              | 2 --
 pkgs/by-name/fu/fuse-archive/package.nix       | 2 --
 pkgs/by-name/gp/gpgme/package.nix              | 5 -----
 pkgs/by-name/in/intel-media-driver/package.nix | 4 ----
 pkgs/by-name/li/libselinux/package.nix         | 2 +-
 pkgs/by-name/na/nasty/package.nix              | 4 ----
 pkgs/by-name/ss/sshfs-fuse/package.nix         | 4 ----
 pkgs/by-name/ta/tayga/package.nix              | 4 ----
 pkgs/by-name/un/unzip/package.nix              | 2 +-
 11 files changed, 2 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/au/autogen/package.nix b/pkgs/by-name/au/autogen/package.nix
index d483d4f897d7..43afba5f4232 100644
--- a/pkgs/by-name/au/autogen/package.nix
+++ b/pkgs/by-name/au/autogen/package.nix
@@ -122,7 +122,6 @@ stdenv.mkDerivation (finalAttrs: {
     # If you are curious about the number 78, it has been cargo-culted from
     # Debian: https://salsa.debian.org/debian/autogen/-/blob/master/debian/rules#L21
     "--enable-timeout=78"
-    "CFLAGS=-D_FILE_OFFSET_BITS=64"
   ]
   ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     # the configure check for regcomp wants to run a host program
diff --git a/pkgs/by-name/bo/bozohttpd/package.nix b/pkgs/by-name/bo/bozohttpd/package.nix
index 6531f5135426..38dff1f392fa 100644
--- a/pkgs/by-name/bo/bozohttpd/package.nix
+++ b/pkgs/by-name/bo/bozohttpd/package.nix
@@ -56,10 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
         "-D_DEFAULT_SOURCE"
         "-D_GNU_SOURCE"
 
-        # ensure that we can serve >2GB files even on 32-bit systems.
-        "-D_LARGEFILE_SOURCE"
-        "-D_FILE_OFFSET_BITS=64"
-
         # unpackaged dependency: https://man.netbsd.org/blocklist.3
         "-DNO_BLOCKLIST_SUPPORT"
       ]
diff --git a/pkgs/by-name/ex/exiv2/package.nix b/pkgs/by-name/ex/exiv2/package.nix
index 25934c1a9605..3a21e9fca89f 100644
--- a/pkgs/by-name/ex/exiv2/package.nix
+++ b/pkgs/by-name/ex/exiv2/package.nix
@@ -46,8 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.is32bit "-D_FILE_OFFSET_BITS=64";
-
   nativeBuildInputs = [
     cmake
     doxygen
diff --git a/pkgs/by-name/fu/fuse-archive/package.nix b/pkgs/by-name/fu/fuse-archive/package.nix
index c316537e7f40..e93aac17c61b 100644
--- a/pkgs/by-name/fu/fuse-archive/package.nix
+++ b/pkgs/by-name/fu/fuse-archive/package.nix
@@ -37,8 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
     boost
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-D_FILE_OFFSET_BITS=64";
-
   makeFlags = [ "prefix=${placeholder "out"}" ];
 
   meta = {
diff --git a/pkgs/by-name/gp/gpgme/package.nix b/pkgs/by-name/gp/gpgme/package.nix
index 427ff1970109..6a6657681d7c 100644
--- a/pkgs/by-name/gp/gpgme/package.nix
+++ b/pkgs/by-name/gp/gpgme/package.nix
@@ -80,11 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
   # fit in the limit. https://github.com/NixOS/nix/pull/1085
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ "--disable-gpg-test" ];
 
-  env.NIX_CFLAGS_COMPILE = toString (
-    # https://www.gnupg.org/documentation/manuals/gpgme/Largefile-Support-_0028LFS_0029.html
-    lib.optional stdenv.hostPlatform.is32bit "-D_FILE_OFFSET_BITS=64"
-  );
-
   enableParallelBuilding = true;
 
   # prevent tests from being run during the buildPhase
diff --git a/pkgs/by-name/in/intel-media-driver/package.nix b/pkgs/by-name/in/intel-media-driver/package.nix
index 3b43f51b34c2..6fcbd7901d1a 100644
--- a/pkgs/by-name/in/intel-media-driver/package.nix
+++ b/pkgs/by-name/in/intel-media-driver/package.nix
@@ -56,10 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DMEDIA_BUILD_FATAL_WARNINGS=OFF"
   ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (
-    stdenv.hostPlatform.system == "i686-linux"
-  ) "-D_FILE_OFFSET_BITS=64";
-
   nativeBuildInputs = [
     cmake
     pkg-config
diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
index e628f0486a38..545fb2a8dcfe 100644
--- a/pkgs/by-name/li/libselinux/package.nix
+++ b/pkgs/by-name/li/libselinux/package.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   hardeningDisable = [ "fortify" ];
 
   env = {
-    NIX_CFLAGS_COMPILE = "-Wno-error -D_FILE_OFFSET_BITS=64";
+    NIX_CFLAGS_COMPILE = "-Wno-error";
   }
   //
     lib.optionalAttrs (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17")
diff --git a/pkgs/by-name/na/nasty/package.nix b/pkgs/by-name/na/nasty/package.nix
index fcdfe5cceebe..27f3b0aef928 100644
--- a/pkgs/by-name/na/nasty/package.nix
+++ b/pkgs/by-name/na/nasty/package.nix
@@ -14,10 +14,6 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "1dznlxr728k1pgy1kwmlm7ivyl3j3rlvkmq34qpwbwbj8rnja1vn";
   };
 
-  # does not apply cleanly with patchPhase/fetchpatch
-  # https://sources.debian.net/src/nasty/0.6-3/debian/patches/02_add_largefile_support.patch
-  env.CFLAGS = "-D_FILE_OFFSET_BITS=64";
-
   buildInputs = [ gpgme ];
 
   installPhase = ''
diff --git a/pkgs/by-name/ss/sshfs-fuse/package.nix b/pkgs/by-name/ss/sshfs-fuse/package.nix
index 2181b51177c7..b5dbe4323465 100644
--- a/pkgs/by-name/ss/sshfs-fuse/package.nix
+++ b/pkgs/by-name/ss/sshfs-fuse/package.nix
@@ -42,10 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.pytest
   ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (
-    stdenv.hostPlatform.system == "i686-linux"
-  ) "-D_FILE_OFFSET_BITS=64";
-
   postInstall = ''
     mkdir -p $out/sbin
     ln -sf $out/bin/sshfs $out/sbin/mount.sshfs
diff --git a/pkgs/by-name/ta/tayga/package.nix b/pkgs/by-name/ta/tayga/package.nix
index 5efecdef4648..bfb7ad74d861 100644
--- a/pkgs/by-name/ta/tayga/package.nix
+++ b/pkgs/by-name/ta/tayga/package.nix
@@ -49,10 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "ExecStart=tayga" "ExecStart=$out/bin/tayga"
   '';
 
-  env = lib.optionalAttrs stdenv.hostPlatform.is32bit {
-    NIX_CFLAGS_COMPILE = "-D_TIME_BITS=64 -D_FILE_OFFSET_BITS=64";
-  };
-
   passthru.tests.tayga = nixosTests.tayga;
 
   doCheck = true;
diff --git a/pkgs/by-name/un/unzip/package.nix b/pkgs/by-name/un/unzip/package.nix
index c1f3d9b7812d..be9bc672f589 100644
--- a/pkgs/by-name/un/unzip/package.nix
+++ b/pkgs/by-name/un/unzip/package.nix
@@ -169,7 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [ "LOCAL_UNZIP=-DNO_LCHMOD" ];
 
   preConfigure = ''
-    sed -i -e 's@CF="-O3 -Wall -I. -DASM_CRC $(LOC)"@CF="-O3 -Wall -I. -DASM_CRC -DLARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 $(LOC)"@' unix/Makefile
+    sed -i -e 's@CF="-O3 -Wall -I. -DASM_CRC $(LOC)"@CF="-O3 -Wall -I. -DASM_CRC $(LOC)"@' unix/Makefile
   '';
 
   installFlags = [
