From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/31] Fix build of gccgo-wrapper on Illumos.
Date: Thu, 03 Apr 2014 17:17:27 +0000
Message-ID: <2117.patch.5a90878c275a@nixpkgs.nixlore.dev>
In-Reply-To: <2117@nixpkgs.nixlore.dev>
References: <2117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2117/commits/5a90878c275a3288e58e612953294d4687348ef8
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When compiling GCC with NIX_ENFORCE_PURITY,
linking libgcc fails because crti.o and friends
aren't part of the nix store.
---
 pkgs/build-support/gcc-wrapper/builder.sh      | 8 ++++++--
 pkgs/build-support/gcc-wrapper/utils.sh        | 2 ++
 pkgs/development/compilers/gcc/4.8/default.nix | 1 -
 pkgs/top-level/all-packages.nix                | 1 +
 4 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/gcc-wrapper/builder.sh b/pkgs/build-support/gcc-wrapper/builder.sh
index e7c3400e9f7f..fd7ee529d60b 100644
--- a/pkgs/build-support/gcc-wrapper/builder.sh
+++ b/pkgs/build-support/gcc-wrapper/builder.sh
@@ -189,6 +189,12 @@ if $ldPath/ld -V 2>&1 |grep Solaris; then
   # Use Solaris specific linker wrapper
   sed -e "s^@ld@^$ldPath/ld^g" < "$ldSolarisWrapper" > "$out/bin/ld-solaris"
   chmod +x "$out/bin/ld-solaris"
+
+  # Allow impure linking to libc objects from /usr/lib/  (required at least by gccgo-wrapper)
+  sed -e 's~@extraPathTests@~    if [[ "$p" == *crt*.o || "$p" == *values-X*.o ]]; then return 1; fi~' \
+    < $utils > $out/nix-support/utils.sh
+else
+  sed -e 's~@extraPathTests@~~' < $utils > $out/nix-support/utils.sh
 fi
 
 
@@ -201,8 +207,6 @@ doSubstitute "$addFlags" "$out/nix-support/add-flags.sh"
 
 doSubstitute "$setupHook" "$out/nix-support/setup-hook"
 
-cp -p $utils $out/nix-support/utils.sh
-
 
 # Propagate the wrapped gcc so that if you install the wrapper, you get
 # tools like gcov, the manpages, etc. as well (including for binutils
diff --git a/pkgs/build-support/gcc-wrapper/utils.sh b/pkgs/build-support/gcc-wrapper/utils.sh
index 753b3772e956..fa19f91bf5d2 100644
--- a/pkgs/build-support/gcc-wrapper/utils.sh
+++ b/pkgs/build-support/gcc-wrapper/utils.sh
@@ -14,6 +14,8 @@ badPath() {
     # the temporary build directory).
     if test "${p:0:1}" != "/"; then return 1; fi
     
+    @extraPathTests@
+
     # Otherwise, the path should refer to the store or some temporary
     # directory (including the build directory).
     test \
diff --git a/pkgs/development/compilers/gcc/4.8/default.nix b/pkgs/development/compilers/gcc/4.8/default.nix
index 1049c23a5558..061d8568adad 100644
--- a/pkgs/development/compilers/gcc/4.8/default.nix
+++ b/pkgs/development/compilers/gcc/4.8/default.nix
@@ -286,7 +286,6 @@ stdenv.mkDerivation ({
     ++ (optional stdenv.isDarwin gnused)
     ;
 
-  NIX_LDFLAGS = stdenv.lib.optionalString  stdenv.isSunOS "-lm -ldl";
 
   preConfigure = ''
     configureFlagsArray=(
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6099a787be4c..38c25a7d80c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25,6 +25,7 @@
   # outside of the store.  Thus, GCC, GFortran, & co. must always look for
   # files in standard system directories (/usr/include, etc.)
   noSysDirs ? (system != "x86_64-darwin"
+               && system != "x86_64-solaris"
                && system != "x86_64-freebsd" && system != "i686-freebsd"
                && system != "x86_64-kfreebsd-gnu")
 
