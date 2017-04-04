From: "Michal Rus" <m@michalrus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libpg_query: init at 9.5-1.4.2
Date: Tue, 04 Apr 2017 18:01:58 +0000
Message-ID: <24631.patch.e5ebdba49cce@nixpkgs.nixlore.dev>
In-Reply-To: <24631@nixpkgs.nixlore.dev>
References: <24631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24631/commits/e5ebdba49cce470bb1eb5ac49ec2bc21cff896af
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libpg_query/default.nix         | 30 +++++++++++++++++++
 .../ruby-modules/gem-config/default.nix       |  8 ++++-
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 39 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/libpg_query/default.nix

diff --git a/pkgs/development/libraries/libpg_query/default.nix b/pkgs/development/libraries/libpg_query/default.nix
new file mode 100644
index 000000000000..b0f334301352
--- /dev/null
+++ b/pkgs/development/libraries/libpg_query/default.nix
@@ -0,0 +1,30 @@
+{ fetchFromGitHub, stdenv }:
+
+stdenv.mkDerivation rec {
+  name = "libpg_query-${version}";
+  version = "9.5-1.4.2";
+
+  src = fetchFromGitHub {
+    owner  = "lfittl";
+    repo   = "libpg_query";
+    rev    = version;
+    sha256 = "0jd6c2ykfm1a32my4a6lqlvsk8flxjh2ma3rp1fxrzygzyinz4l3";
+  };
+
+  installPhase = ''
+    mkdir -p $out/lib $out/include
+    cp libpg_query.a $out/lib
+    cp pg_query.h $out/include
+  '';
+
+  meta = {
+    homepage = https://github.com/lfittl/libpg_query;
+    description = "C library for accessing the PostgreSQL parser outside of the server environment";
+    longDescription = ''
+      This library uses the actual PostgreSQL server source to parse
+      SQL queries and return the internal PostgreSQL parse tree.
+    '';
+    license = stdenv.lib.licenses.bsd3;
+    platforms = stdenv.lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 02fe9f50558e..7642fe265fe8 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -18,7 +18,7 @@
 # (to make gems behave if necessary).
 
 { lib, fetchurl, writeScript, ruby, kerberos, libxml2, libxslt, python, stdenv, which
-, libiconv, postgresql, v8_3_16_14, clang, sqlite, zlib, imagemagick
+, libiconv, postgresql, libpg_query, v8_3_16_14, clang, sqlite, zlib, imagemagick
 , pkgconfig , ncurses, xapian_1_2_22, gpgme, utillinux, fetchpatch, tzdata, icu, libffi
 , cmake, libssh2, openssl, mysql, darwin, git, perl, gecode_3, curl
 , libmsgpack, qt48, libsodium, snappy, libossp_uuid, lxc
@@ -129,6 +129,12 @@ in
     ];
   };
 
+  pg_query = attrs: {
+    postPatch = ''
+      ln -s ${libpg_query}/lib ${libpg_query.name}
+    '';
+  };
+
   puma = attrs: {
     buildInputs = [ openssl ];
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a9c07f9d7c8..8fa5bd89cbfc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8685,6 +8685,8 @@ with pkgs;
 
   libpgf = callPackage ../development/libraries/libpgf { };
 
+  libpg_query = callPackage ../development/libraries/libpg_query { };
+
   libpng = callPackage ../development/libraries/libpng { };
   libpng_apng = libpng.override { apngSupport = true; };
   libpng12 = callPackage ../development/libraries/libpng/12.nix { };
