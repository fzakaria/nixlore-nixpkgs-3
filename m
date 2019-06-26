From: "Eduard-Mihai Burtescu" <edy.burt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: support running the testsuite.
Date: Wed, 26 Jun 2019 11:58:30 +0000
Message-ID: <63808.patch.3af8aeef5419@nixpkgs.nixlore.dev>
In-Reply-To: <63808@nixpkgs.nixlore.dev>
References: <63808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63808/commits/3af8aeef5419ce1964af58a99c9a7ca42ce66f3d
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/9/default.nix | 6 +++++-
 pkgs/development/compilers/gcc/builder.sh    | 2 ++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/9/default.nix b/pkgs/development/compilers/gcc/9/default.nix
index 0d75de7557be..aa0b68deca6a 100644
--- a/pkgs/development/compilers/gcc/9/default.nix
+++ b/pkgs/development/compilers/gcc/9/default.nix
@@ -12,6 +12,8 @@
 , libelf                      # optional, for link-time optimizations (LTO)
 , isl ? null # optional, for the Graphite optimization framework.
 , zlib ? null
+, expect ? null # optional, for running the testsuite.
+, dejagnu ? null # optional, for running the testsuite.
 , enableMultilib ? false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
@@ -192,7 +194,9 @@ stdenv.mkDerivation ({
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ texinfo which gettext ]
-    ++ (optional (perl != null) perl);
+    ++ (optional (perl != null) perl)
+    ++ (optional (expect != null) expect)
+    ++ (optional (expect != null) dejagnu);
 
   # For building runtime libs
   depsBuildTarget =
diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
index 07a003691d6b..fa234084939e 100644
--- a/pkgs/development/compilers/gcc/builder.sh
+++ b/pkgs/development/compilers/gcc/builder.sh
@@ -122,6 +122,8 @@ if test "$noSysDirs" = "1"; then
         "CFLAGS_FOR_TARGET=$EXTRA_TARGET_FLAGS $EXTRA_TARGET_LDFLAGS"
         "CXXFLAGS_FOR_TARGET=$EXTRA_TARGET_FLAGS $EXTRA_TARGET_LDFLAGS"
         "FLAGS_FOR_TARGET=$EXTRA_TARGET_FLAGS $EXTRA_TARGET_LDFLAGS"
+
+        "RUNTESTFLAGS=--tool_opts '$EXTRA_TARGET_FLAGS $EXTRA_TARGET_LDFLAGS'"
     )
 
     if test -z "${targetConfig-}"; then
