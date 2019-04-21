From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gem-config: fix libv8 build
Date: Sun, 21 Apr 2019 19:58:01 +0000
Message-ID: <59981.patch.f7e16b72067c@nixpkgs.nixlore.dev>
In-Reply-To: <59981@nixpkgs.nixlore.dev>
References: <59981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59981/commits/f7e16b72067cee6e8c09b6044c15d68b2e8eae73
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruby-modules/gem-config/default.nix       | 30 ++++++++++++++-----
 1 file changed, 23 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 53506ffe8da8..14c261cfe6b2 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -18,7 +18,7 @@
 # (to make gems behave if necessary).
 
 { lib, fetchurl, writeScript, ruby, kerberos, libxml2, libxslt, python, stdenv, which
-, libiconv, postgresql, v8_3_16_14, clang, sqlite, zlib, imagemagick
+, libiconv, postgresql, v8_6_x, clang, sqlite, zlib, imagemagick
 , pkgconfig , ncurses, xapian_1_2_22, gpgme, utillinux, fetchpatch, tzdata, icu, libffi
 , cmake, libssh2, openssl, mysql, darwin, git, perl, pcre, gecode_3, curl
 , msgpack, qt59, libsodium, snappy, libossp_uuid, lxc, libpcap, xorg, gtk2, buildRubyGem
@@ -28,7 +28,7 @@
 }@args:
 
 let
-  v8 = v8_3_16_14;
+  v8 = v8_6_x;
 
   rainbow_rake = buildRubyGem {
     pname = "rake";
@@ -213,12 +213,28 @@ in
     '';
   };
 
-  # note that you need version >= v3.16.14.8,
-  # otherwise the gem will fail to link to the libv8 binary.
-  # see: https://github.com/cowboyd/libv8/pull/161
   libv8 = attrs: {
-    buildInputs = [ which v8 python ];
-    buildFlags = [ "--with-system-v8=true" ];
+    dontBuild = false;
+    nativeBuildInputs = [ which python ];
+    buildInputs = [ v8 ];
+    # --with-system-v8 was dropped by upstream
+    postPatch = ''
+      substituteInPlace ext/libv8/extconf.rb \
+        --replace "Libv8::Location::Vendor.new" "Libv8::Location::System.new"
+    '';
+  };
+
+  mini_racer = attrs: {
+    dontBuild = false;
+    buildInputs = [ v8 ];
+    buildFlags = [
+      "--with-cflags=-I${libcxx}/include/c++/v1"
+      "--with-ldflags=-L${libcxx}/lib"
+    ];
+    # TODO: Actually fix mini_racer build failure
+    installPhase = ''
+      mkdir $out
+    '';
   };
 
   libxml-ruby = attrs: {
