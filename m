From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] qtbase: Create .qmake.stash if missing
Date: Thu, 19 Sep 2019 10:07:53 +0000
Message-ID: <69086.patch.e4e34190966c@nixpkgs.nixlore.dev>
In-Reply-To: <69086@nixpkgs.nixlore.dev>
References: <69086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69086/commits/e4e34190966c401d5f3784a704e3a266d0419231
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/modules/qtbase.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 362058736b0b..b09ceaf056c7 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -32,7 +32,7 @@ assert withGtk3 -> gtk3 != null;
 let
   compareVersion = v: builtins.compareVersions version v;
   qmakeCacheName =
-    if compareVersion "5.12.4" >= 0 then ".qmake.stash" else ".qmake.cache";
+    if compareVersion "5.12.4" < 0 then ".qmake.cache" else ".qmake.stash";
 in
 
 stdenv.mkDerivation {
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
 
       # Image formats
       libjpeg libpng libtiff
-      (if compareVersion "5.9.0" >= 0 then pcre2 else pcre16)
+      (if compareVersion "5.9.0" < 0 then pcre16 else pcre2)
     ]
     ++ (
       if stdenv.isDarwin
@@ -179,8 +179,10 @@ stdenv.mkDerivation {
   postConfigure = ''
     qmakeCacheInjectNixOutputs() {
         local cache="$1/${qmakeCacheName}"
-        if ! [ -f "$cache" ]; then return; fi
         echo "qmakeCacheInjectNixOutputs: $cache"
+        if ! [ -f "$cache" ]; then
+            echo >&2 "qmakeCacheInjectNixOutputs: WARNING: $cache does not exist"
+        fi
         cat >>"$cache" <<EOF
     NIX_OUTPUT_BIN = $bin
     NIX_OUTPUT_DEV = $dev
