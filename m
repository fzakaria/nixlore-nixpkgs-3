From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ustream-ssl: switch from ssl_implementation to openssl
Date: Wed, 23 Dec 2026 20:02:42 +0000
Message-ID: <606602.patch.743e172acdd2@nixpkgs.nixlore.dev>
In-Reply-To: <606602@nixpkgs.nixlore.dev>
References: <606602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606602/commits/743e172acdd22ab34ca88b88b87dc0b64fc15b67
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With mbedTLS removed, OpenSSL is the only remaining backend, so ssl_implementation is no longer needed.
---
 pkgs/development/libraries/ustream-ssl/default.nix | 12 +++++-------
 pkgs/top-level/all-packages.nix                    |  2 +-
 2 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/ustream-ssl/default.nix b/pkgs/development/libraries/ustream-ssl/default.nix
index e787cdf8adc5..e7c1c656c459 100644
--- a/pkgs/development/libraries/ustream-ssl/default.nix
+++ b/pkgs/development/libraries/ustream-ssl/default.nix
@@ -5,7 +5,7 @@
   cmake,
   pkg-config,
   libubox-nossl,
-  ssl_implementation,
+  openssl,
 }:
 
 stdenv.mkDerivation {
@@ -22,22 +22,20 @@ stdenv.mkDerivation {
     sed -r \
         -e "s|ubox_include_dir libubox/ustream.h|ubox_include_dir libubox/ustream.h HINTS ${libubox-nossl}/include|g" \
         -e "s|ubox_library NAMES ubox|ubox_library NAMES ubox HINTS ${libubox-nossl}/lib|g" \
-        -e "s|^  FIND_LIBRARY\((.+)\)|  FIND_LIBRARY\(\1 HINTS ${
-          if ssl_implementation ? lib then ssl_implementation.lib else ssl_implementation.out
-        }\)|g" \
+        -e "s|^  FIND_LIBRARY\((.+)\)|  FIND_LIBRARY\(\1 HINTS ${openssl}\)|g" \
         -i CMakeLists.txt
   '';
 
-  cmakeFlags = [ "-D${lib.toUpper ssl_implementation.pname}=ON" ];
+  cmakeFlags = [ "-DOPENSSL=ON" ];
 
   nativeBuildInputs = [
     cmake
     pkg-config
   ];
-  buildInputs = [ ssl_implementation ];
+  buildInputs = [ openssl ];
 
   passthru = {
-    inherit ssl_implementation;
+    inherit openssl;
   };
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd366aac2540..a4506ace7bfc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4925,7 +4925,7 @@ with pkgs;
 
   inherit (cosmopolitan) cosmocc;
 
-  ustream-ssl = callPackage ../development/libraries/ustream-ssl { ssl_implementation = openssl; };
+  ustream-ssl = callPackage ../development/libraries/ustream-ssl { };
 
   # Make bdb5 the default as it is the last release under the custom
   # bsd-like license
