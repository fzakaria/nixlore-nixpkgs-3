From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdarr: 3.11.00 -> 3.14.00
Date: Fri, 18 Dec 2026 12:04:42 +0000
Message-ID: <604184.patch.b893c64dc87b@nixpkgs.nixlore.dev>
In-Reply-To: <604184@nixpkgs.nixlore.dev>
References: <604184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604184/commits/b893c64dc87ba4838e115628b60988d075cdb1da
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdarr/mktdarr.nix | 4 ++--
 pkgs/by-name/td/tdarr/node.nix    | 6 +++---
 pkgs/by-name/td/tdarr/package.nix | 8 ++------
 pkgs/by-name/td/tdarr/server.nix  | 6 +++---
 4 files changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/td/tdarr/mktdarr.nix b/pkgs/by-name/td/tdarr/mktdarr.nix
index e18b31e03dac..64907879cad7 100644
--- a/pkgs/by-name/td/tdarr/mktdarr.nix
+++ b/pkgs/by-name/td/tdarr/mktdarr.nix
@@ -142,9 +142,9 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace node_modules/exiftool-vendored.pl/bin/exiftool \
       --replace-fail "#!/usr/bin/perl" "#!${perl}/bin/perl"
 
-    # * exiftool-vendored checks for /usr/bin/perl existence; when missing (NixOS), it sets ignoreShebang=true which breaks spawn by using shell:true with an env lacking PATH. Since we patched the shebang, force ignoreShebang to false.
+    # * exiftool-vendored checks for /usr/bin/perl existence; when missing (NixOS), it sets ignoreShebang=true which breaks spawn by using shell:true with an env lacking PATH. Point it at nixpkgs perl instead.
     substituteInPlace node_modules/exiftool-vendored/index.js \
-      --replace-fail '!_fs.existsSync("/usr/bin/perl")' 'false'
+      --replace-fail 'var PERL = "/usr/bin/perl";' 'var PERL = "${perl}/bin/perl";'
 
     # * Substitute in nixpkgs version of pnpm as autopatchelf breaks the bundled copy see: https://github.com/NixOS/nixpkgs/issues/544841
     rm ./runtime/pnpm
diff --git a/pkgs/by-name/td/tdarr/node.nix b/pkgs/by-name/td/tdarr/node.nix
index 5f1de1b50565..868cb0ab764b 100644
--- a/pkgs/by-name/td/tdarr/node.nix
+++ b/pkgs/by-name/td/tdarr/node.nix
@@ -5,9 +5,9 @@ mkTdarr {
   component = "node";
 
   hashes = {
-    linux_x64 = "sha256-pgsW0ynmXJhzAEW8/F/FGizDsDti4iVRkPpWFw+78CM=";
-    linux_arm64 = "sha256-WT8Gt0PtBPFW/gDTVYTgCtB3kSGR4agHwpayWHhT6gs=";
-    darwin_arm64 = "sha256-W0hBLYhDOyD2Lps5m9/Bc7pXcdx+kvh/RGLPGuEJ3iU=";
+    linux_x64 = "sha256-Eu3bagwPkHQVdOUXtIpbSh91sMb0ClTWcFIGy7XA3Uk=";
+    linux_arm64 = "sha256-ChK16ATFKtvlRomDGxan3SA6vTwjCfDo7Yey61jQiM4=";
+    darwin_arm64 = "sha256-v8kWURmSjRnwZlF7ugInEjc5kc8UiRbw5tsUh0+aUQk=";
   };
 
   includeInPath = [ ccextractor ];
diff --git a/pkgs/by-name/td/tdarr/package.nix b/pkgs/by-name/td/tdarr/package.nix
index aeef4fa92d8a..e9b8883590e6 100644
--- a/pkgs/by-name/td/tdarr/package.nix
+++ b/pkgs/by-name/td/tdarr/package.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "3.11.00";
+  version = "3.14.00";
 
   mkTdarr = callPackage ./mktdarr.nix { inherit version; };
   server = callPackage ./server.nix { inherit mkTdarr; };
@@ -36,11 +36,7 @@ symlinkJoin {
     description = "Distributed transcode automation using FFmpeg/HandBrake (includes both server and node)";
     homepage = "https://tdarr.io";
     license = lib.licenses.unfree;
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "aarch64-darwin"
-    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ mistyttm ];
   };
 }
diff --git a/pkgs/by-name/td/tdarr/server.nix b/pkgs/by-name/td/tdarr/server.nix
index 21c1858daf01..7b59d9a79ece 100644
--- a/pkgs/by-name/td/tdarr/server.nix
+++ b/pkgs/by-name/td/tdarr/server.nix
@@ -5,9 +5,9 @@ mkTdarr {
   component = "server";
 
   hashes = {
-    linux_x64 = "sha256-sb/hE7cIqIS8VUSunvtGz+qiNA1IsVCR1qPCH2tAal0=";
-    linux_arm64 = "sha256-+wUcTwed4855eSktU4wZTRBfuMRszB5T28lmY2z3HYg=";
-    darwin_arm64 = "sha256-xW2qVztJUe+CAihyubwEQsoEThnGau5TtTUQNIYGpCw=";
+    linux_x64 = "sha256-PP8rA7VKC4Ans03AdCnvJqJIn8qIrxn0YZvueWzMlbk=";
+    linux_arm64 = "sha256-lRG5apKwXFaZ+kedfy+jARsMefGxNFk3cAYRYbUSL04=";
+    darwin_arm64 = "sha256-vyj3t/T7iYihbo3eUe/P05f4KkeGMwhVvjGnEIae3CI=";
   };
 
   includeInPath = [ ccextractor ];
