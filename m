From: =?utf-8?q?Val=C3=A9rian_Galliat?= <val@codejam.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update io.js
Date: Sun, 22 Feb 2015 13:41:38 +0000
Message-ID: <6516.patch.63f7dc60ffe1@nixpkgs.nixlore.dev>
In-Reply-To: <6516@nixpkgs.nixlore.dev>
References: <6516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6516/commits/63f7dc60ffe1cf64d7bed0ec4d70542eed426b2d
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/update-iojs       | 43 -----------------------
 pkgs/development/web/iojs/default.nix |  6 ++--
 pkgs/development/web/iojs/update-iojs | 49 +++++++++++++++++++++++++++
 3 files changed, 52 insertions(+), 46 deletions(-)
 delete mode 100755 maintainers/scripts/update-iojs
 create mode 100755 pkgs/development/web/iojs/update-iojs

diff --git a/maintainers/scripts/update-iojs b/maintainers/scripts/update-iojs
deleted file mode 100755
index e9accf273bf8..000000000000
--- a/maintainers/scripts/update-iojs
+++ /dev/null
@@ -1,43 +0,0 @@
-#!/bin/sh
-
-latest() {
-    curl -s "$1" | grep 'href="v' \
-        | tail -1 | sed 's/.*href="v//;s/\/".*//'
-}
-
-latest_log() {
-    echo "Getting latest $1 version from $2" >&2
-    version=$(latest "$2")
-    echo " -> $version" >&2
-    echo "$version"
-}
-
-url() {
-    nix-instantiate -A "$1" 2> /dev/null | xargs cat \
-        | sed 's/.*"urls","//;s/".*//'
-}
-
-hash() {
-    nix-prefetch-url "$1" 2> /dev/null
-}
-
-hash_log() {
-    echo "Finding hash for $1" >&2
-    value=$(hash "$1")
-    echo " -> $value" >&2
-    echo "$value"
-}
-
-stable=$(latest_log stable 'https://iojs.org/dist/')
-nightly=$(latest_log nightly 'https://iojs.org/download/nightly/')
-
-sed -i \
-    "/version = if nightly/s/then.*/then \"$nightly\" else \"$stable\";/" \
-    pkgs/development/web/iojs/default.nix
-
-stableHash=$(hash_log "$(url iojs.src)")
-nightlyHash=$(hash_log "$(url iojs-nightly.src)")
-
-sed -i \
-    "/sha256 = if nightly/{N;s/\"[^\"]*\"/\"$nightlyHash\"/;N;s/\"[^\"]*\";/\"$stableHash\";/}" \
-    pkgs/development/web/iojs/default.nix
diff --git a/pkgs/development/web/iojs/default.nix b/pkgs/development/web/iojs/default.nix
index 3129b10f7b80..e13877e871ea 100644
--- a/pkgs/development/web/iojs/default.nix
+++ b/pkgs/development/web/iojs/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, python, utillinux, openssl, http-parser, zlib, nightly ? false }:
 
 let
-  version = if nightly then "1.2.1-nightly20150213f0296933f8" else "1.2.0";
+  version = if nightly then "1.2.1-nightly201502201bf91878e7" else "1.3.0";
   inherit (stdenv.lib) optional maintainers licenses platforms;
 in stdenv.mkDerivation {
   name = "iojs-${version}";
@@ -11,8 +11,8 @@ in stdenv.mkDerivation {
           then "https://iojs.org/download/nightly/v${version}/iojs-v${version}.tar.gz"
           else "https://iojs.org/dist/v${version}/iojs-v${version}.tar.gz";
     sha256 = if nightly
-             then "0v9njaggddi128v58rd34qknph8pn9c653gqd4y29l1mwjvqg62s"
-             else "17axqswpl252gliak1wjc2l9jk6n5jqdfa9f1vv7x9acj776yrik";
+             then "1bk0jiha7n3s9xawj77d4q1navq28pq061w2wa6cs70lik7n6ri4"
+             else "08g0kmz2978jrfx4551fi12ypcsv9p6vic89lfs08ki7ajw2yrgb";
   };
 
   prePatch = ''
diff --git a/pkgs/development/web/iojs/update-iojs b/pkgs/development/web/iojs/update-iojs
new file mode 100755
index 000000000000..e0e073a0ff9b
--- /dev/null
+++ b/pkgs/development/web/iojs/update-iojs
@@ -0,0 +1,49 @@
+#!/bin/sh -e
+#
+# Fetch the latest io.js release (stable/nightly) and update
+# `default.nix` in this directory.
+#
+
+cd "$(dirname "$0")"
+
+latest() {
+    curl -s "$1" | grep 'href="v' \
+        | tail -1 | sed 's/.*href="v//;s/\/".*//'
+}
+
+latest_log() {
+    echo "Getting latest $1 version from $2" >&2
+    version=$(latest "$2")
+    echo " -> $version" >&2
+    echo "$version"
+}
+
+url() {
+    nix-instantiate -A "$1" 2> /dev/null | xargs cat \
+        | sed 's/.*"urls","//;s/".*//'
+}
+
+hash() {
+    nix-prefetch-url "$1" 2> /dev/null
+}
+
+hash_log() {
+    echo "Finding hash for $1" >&2
+    value=$(hash "$1")
+    echo " -> $value" >&2
+    echo "$value"
+}
+
+stable=$(latest_log stable 'https://iojs.org/dist/')
+nightly=$(latest_log nightly 'https://iojs.org/download/nightly/')
+
+sed -i \
+    "/version = if nightly/s/then.*/then \"$nightly\" else \"$stable\";/" \
+    default.nix
+
+stableHash=$(hash_log "$(url iojs.src)")
+nightlyHash=$(hash_log "$(url iojs-nightly.src)")
+
+sed -i \
+    "/sha256 = if nightly/{N;s/\"[^\"]*\"/\"$nightlyHash\"/;N;s/\"[^\"]*\";/\"$stableHash\";/}" \
+    default.nix
