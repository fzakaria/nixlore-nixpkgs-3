From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] db60: decouple from generic.nix
Date: Sun, 27 Dec 2026 20:15:11 +0000
Message-ID: <608202.patch.f54f417960b8@nixpkgs.nixlore.dev>
In-Reply-To: <608202@nixpkgs.nixlore.dev>
References: <608202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608202/commits/f54f417960b87d3bba790a0b529447217d28e521
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/db/db-6.0.nix | 127 ++++++++++++++++++++---
 1 file changed, 114 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/db/db-6.0.nix b/pkgs/development/libraries/db/db-6.0.nix
index a1bc3c4f0707..846a6f90bcd5 100644
--- a/pkgs/development/libraries/db/db-6.0.nix
+++ b/pkgs/development/libraries/db/db-6.0.nix
@@ -5,19 +5,120 @@
   fetchurl,
   autoreconfHook,
   autoconf269,
-  ...
-}@args:
+  compat185 ? true,
+  dbmSupport ? false,
+  cxxSupport ? true,
+}:
 
-import ./generic.nix (
-  args
-  // {
-    version = "6.0.30";
+let
+  extraPatches = [
+    ./clang-6.0.patch
+    ./CVE-2017-10140-cwd-db_config.patch
+    ./darwin-mutexes.patch
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "db";
+  version = "6.0.30";
+
+  src = fetchurl {
+    url = "https://download.oracle.com/berkeley-db/db-${finalAttrs.version}.tar.gz";
     sha256 = "1lhglbvg65j5slrlv7qv4vi3cvd7kjywa07gq1abzschycf4p3k0";
+  };
+
+  # autoreconfHook: the provided configure script features `main` returning implicit `int`,
+  # which causes configure checks to work incorrectly with clang 16.
+  nativeBuildInputs = lib.optionals stdenv.cc.isClang [ autoconf269 ] ++ [ autoreconfHook ];
+
+  strictDeps = true;
+
+  patches = [
+    (fetchpatch {
+      name = "gcc15.patch";
+      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/sys-libs/db/files/db-4.8.30-tls-configure.patch?id=1ae36006c79ef705252f5f7009e79f6add7dc353";
+      hash = "sha256-OzQL+kgXtcvhvyleDLuH1abhY4Shb/9IXx4ZkeFbHOA=";
+    })
+  ]
+  ++ extraPatches;
+
+  outputs = [
+    "bin"
+    "out"
+    "dev"
+  ];
+
+  # Required when regenerated the configure script to make sure the vendored macros are found.
+  autoreconfFlags = [
+    "-fi"
+    "-Iaclocal"
+    "-Iaclocal_java"
+  ];
+
+  preAutoreconf = ''
+    pushd dist
+    # Upstream’s `dist/s_config` cats everything into `aclocal.m4`, but that doesn’t work with
+    # autoreconfHook, so cat `config.m4` to another file. Otherwise, it won’t be found by `aclocal`.
+    cat aclocal/config.m4 >> aclocal/options.m4
+  '';
+
+  # This isn’t pretty. The version information is kept separate from the configure script.
+  # After the configure script is regenerated, the version information has to be replaced with the
+  # contents of `dist/RELEASE`.
+  postAutoreconf = ''
+    (
+      declare -a vars=(
+        "DB_VERSION_FAMILY"
+        "DB_VERSION_RELEASE"
+        "DB_VERSION_MAJOR"
+        "DB_VERSION_MINOR"
+        "DB_VERSION_PATCH"
+        "DB_VERSION_STRING"
+        "DB_VERSION_FULL_STRING"
+        "DB_VERSION_UNIQUE_NAME"
+        "DB_VERSION"
+      )
+      source RELEASE
+      for var in "''${vars[@]}"; do
+        sed -e "s/__EDIT_''${var}__/''${!var}/g" -i configure
+      done
+    )
+    popd
+  '';
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=incompatible-pointer-types"
+  ];
+
+  configureFlags = [
+    (if cxxSupport then "--enable-cxx" else "--disable-cxx")
+    (if compat185 then "--enable-compat185" else "--disable-compat185")
+  ]
+  ++ lib.optional dbmSupport "--enable-dbm"
+  ++ lib.optional stdenv.hostPlatform.isFreeBSD "--with-pic";
+
+  preConfigure = ''
+    cd build_unix
+    configureScript=../dist/configure
+  '';
+
+  postInstall = ''
+    rm -rf $out/docs
+  '';
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  checkPhase = ''
+    make examples_c examples_cxx
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://www.oracle.com/database/technologies/related/berkeleydb.html";
+    description = "Berkeley DB";
     license = lib.licenses.agpl3Only;
-    extraPatches = [
-      ./clang-6.0.patch
-      ./CVE-2017-10140-cwd-db_config.patch
-      ./darwin-mutexes.patch
-    ];
-  }
-)
+    platforms = lib.platforms.unix;
+  };
+})
