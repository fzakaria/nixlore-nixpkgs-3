From: "svantepolk" <svantepolk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fixup! raylib: Init at 2.6.0
Date: Tue, 31 Mar 2020 09:18:42 +0000
Message-ID: <83861.patch.14e2faeeb6b3@nixpkgs.nixlore.dev>
In-Reply-To: <83861@nixpkgs.nixlore.dev>
References: <83861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83861/commits/14e2faeeb6b3224496dda8691c9a52ba85e4b53a
X-GitHub-Login: svantepolk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libraylib/default.nix           | 28 ++++++++-----------
 1 file changed, 11 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/libraries/libraylib/default.nix b/pkgs/development/libraries/libraylib/default.nix
index fae77abba68d..f9bdf93c0fed 100644
--- a/pkgs/development/libraries/libraylib/default.nix
+++ b/pkgs/development/libraries/libraylib/default.nix
@@ -1,25 +1,12 @@
 with import <nixpkgs> { };
-let
-  version = "2.6.0";
-  name = "raylib-${version}";
-  hash = "494e95eaf8daf3f086116dfd6a5fd2e9a2166fc744eabf4f3067bf887d4fb5ef";
-in
-stdenv.mkDerivation {
-  inherit name;
 
-  meta = {
-    description = "A simple and easy-to-use library to enjoy videogames programming";
-    repo = "raylib";
-    owner = "raysan5";
-    license = stdenv.lib.licenses.zlib;
-    maintainers = [ stdenv.lib.mantainers.svantepolk ];
-    rev = version;
-    sha256 = hash;
-  };
+stdenv.mkDerivation {
+  pname = "raylib";
+  version = "2.6.0";
 
   src = fetchurl {
     url = "https://github.com/raysan5/raylib/archive/2.6.0.tar.gz";
-    sha256 = hash;
+    sha256 = "494e95eaf8daf3f086116dfd6a5fd2e9a2166fc744eabf4f3067bf887d4fb5ef";
   };
 
   buildInputs = [
@@ -33,4 +20,11 @@ stdenv.mkDerivation {
   ];
 
   nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "A simple and easy-to-use library to enjoy videogames programming";
+    homepage = "https://www.raylib.com";
+    license = stdenv.lib.licenses.zlib;
+    maintainers = [ stdenv.lib.mantainers.svantepolk ];
+  };
 }
