From: "Eric Seidel" <gridaphobe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] more CC=cc to prevent retained references to bootstrap-tools
Date: Tue, 03 Mar 2015 22:09:00 +0000
Message-ID: <6653.patch.b38db168f37a@nixpkgs.nixlore.dev>
In-Reply-To: <6653@nixpkgs.nixlore.dev>
References: <6653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6653/commits/b38db168f37a8dd1f7ed1fa2a9cd264218a04da0
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gmp/5.1.x.nix    | 2 --
 pkgs/development/libraries/icu/default.nix  | 8 +++++++-
 pkgs/development/libraries/serf/default.nix | 2 +-
 pkgs/shells/bash/default.nix                | 4 +++-
 pkgs/tools/networking/curl/default.nix      | 8 ++++++--
 5 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/gmp/5.1.x.nix b/pkgs/development/libraries/gmp/5.1.x.nix
index 4ad96e03d27a..355a1fedd812 100644
--- a/pkgs/development/libraries/gmp/5.1.x.nix
+++ b/pkgs/development/libraries/gmp/5.1.x.nix
@@ -18,8 +18,6 @@ stdenv.mkDerivation rec {
     # Build a "fat binary", with routines for several sub-architectures
     # (x86), except on Solaris where some tests crash with "Memory fault".
     # See <http://hydra.nixos.org/build/2760931>, for instance.
-    #
-    # no darwin because gmp uses ASM that clang doesn't like
     optional (!stdenv.isSunOS) "--enable-fat"
     ++ (if cxx then [ "--enable-cxx"  ]
                else [ "--disable-cxx" ])
diff --git a/pkgs/development/libraries/icu/default.nix b/pkgs/development/libraries/icu/default.nix
index ee8dc5945987..ba2bb3142475 100644
--- a/pkgs/development/libraries/icu/default.nix
+++ b/pkgs/development/libraries/icu/default.nix
@@ -27,10 +27,16 @@ stdenv.mkDerivation {
 
   preConfigure = ''
     sed -i -e "s|/bin/sh|${stdenv.shell}|" configure
+  '' + stdenv.lib.optionalString stdenv.isDarwin ''
+    export INSTALL="install -c"
   '';
 
   configureFlags = "--disable-debug" +
-    stdenv.lib.optionalString stdenv.isDarwin " --enable-rpath";
+    stdenv.lib.optionalString stdenv.isDarwin
+      # CC=cc works regardless of gcc or clang, and this prevents the generated
+      # output from retaining unnecessary absolute references to our bootstrap
+      # tools during the darwin stdenv bootstrapping
+      " CC=cc CXX=c++ SHELL=bash --enable-rpath";
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/development/libraries/serf/default.nix b/pkgs/development/libraries/serf/default.nix
index df8749622bea..f99c040ae11f 100644
--- a/pkgs/development/libraries/serf/default.nix
+++ b/pkgs/development/libraries/serf/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   buildPhase = ''
     scons PREFIX="$out" OPENSSL="${openssl}" ZLIB="${zlib}" APR="$(echo "${apr}"/bin/*-config)" \
         APU="$(echo "${aprutil}"/bin/*-config)" CC="${
-          if stdenv.isDarwin then "clang" else "${stdenv.cc}/bin/gcc"
+          if stdenv.isDarwin then "cc" else "${stdenv.cc}/bin/gcc"
         }" ${
           if stdenv.isDarwin then "" else "GSSAPI=\"${kerberos}\""
         }
diff --git a/pkgs/shells/bash/default.nix b/pkgs/shells/bash/default.nix
index cc3108841b61..3f985454039b 100644
--- a/pkgs/shells/bash/default.nix
+++ b/pkgs/shells/bash/default.nix
@@ -41,7 +41,9 @@ stdenv.mkDerivation rec {
       " bash_cv_job_control_missing=nomissing bash_cv_sys_named_pipes=nomissing";
   };
 
-  configureFlags = baseConfigureFlags;
+  # The CC=cc prevents the generated bashbug script from permanently holding onto a
+  # reference to our bootstrap compiler during darwin stdenv bootstrapping
+  configureFlags = baseConfigureFlags + stdenv.lib.optionalString stdenv.isDarwin " CC=cc";
 
   # Note: Bison is needed because the patches above modify parse.y.
   nativeBuildInputs = [bison]
diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index fa0a15ea044d..8f917e2de06f 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -44,11 +44,15 @@ stdenv.mkDerivation rec {
       ( if sslSupport then "--with-ssl=${openssl}" else "--without-ssl" )
       ( if scpSupport then "--with-libssh2=${libssh2}" else "--without-libssh2" )
     ]
+    # CC=cc works regardless of gcc or clang, and this prevents the generated
+    # output from retaining unnecessary absolute references to our bootstrap
+    # tools during the darwin stdenv bootstrapping
+    ++ stdenv.lib.optional stdenv.isDarwin "CC=cc"
     ++ stdenv.lib.optional c-aresSupport "--enable-ares=${c-ares}"
     ++ stdenv.lib.optional gssSupport "--with-gssapi=${gss}";
 
-  CXX = "g++";
-  CXXCPP = "g++ -E";
+  CXX    = if stdenv.isDarwin then "c++"    else "g++";
+  CXXCPP = if stdenv.isDarwin then "c++ -E" else "g++ -E";
 
   crossAttrs = {
     # We should refer to the cross built openssl
