From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] guile: hook the cache properly
Date: Sun, 08 Jul 2018 14:36:08 +0000
Message-ID: <43221.patch.997c0add4025@nixpkgs.nixlore.dev>
In-Reply-To: <43221@nixpkgs.nixlore.dev>
References: <43221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43221/commits/997c0add402574f1894fb97011619e443c9fa51e
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pre-compiled .go files are put in the lib/guile folder when they
exist.
---
 .../interpreters/guile/setup-hook-2.0.sh        | 17 +++++++++--------
 .../interpreters/guile/setup-hook-2.2.sh        | 17 +++++++++--------
 2 files changed, 18 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/interpreters/guile/setup-hook-2.0.sh b/pkgs/development/interpreters/guile/setup-hook-2.0.sh
index c7fb4f70fc6a..bb5adbfcac1d 100644
--- a/pkgs/development/interpreters/guile/setup-hook-2.0.sh
+++ b/pkgs/development/interpreters/guile/setup-hook-2.0.sh
@@ -1,12 +1,13 @@
 addGuileLibPath () {
-    if test -d "$1/share/guile/site/2.0"
-    then
-        export GUILE_LOAD_PATH="${GUILE_LOAD_PATH}${GUILE_LOAD_PATH:+:}$1/share/guile/site/2.0"
-        export GUILE_LOAD_COMPILED_PATH="${GUILE_LOAD_COMPILED_PATH}${GUILE_LOAD_COMPILED_PATH:+:}$1/share/guile/site/2.0"
-    elif test -d "$1/share/guile/site"
-    then
-        export GUILE_LOAD_PATH="${GUILE_LOAD_PATH}${GUILE_LOAD_PATH:+:}$1/share/guile/site"
-        export GUILE_LOAD_COMPILED_PATH="${GUILE_LOAD_COMPILED_PATH}${GUILE_LOAD_COMPILED_PATH:+:}$1/share/guile/site"
+    local ver=2.0
+    if [[ -d "$1/share/guile/site/$ver" ]]; then
+        addToSearchPath GUILE_LOAD_PATH "$1/share/guile/site/$ver"
+    elif [[ -d "$1/share/guile/site" ]]; then
+        addToSearchPath GUILE_LOAD_PATH "$1/share/guile/site"
+    fi
+
+    if [[ -d "$1/lib/guile/$ver/site-ccache" ]]; then
+        addToSearchPath GUILE_LOAD_COMPILED_PATH "$1/lib/guile/$ver/site-ccache"
     fi
 }
 
diff --git a/pkgs/development/interpreters/guile/setup-hook-2.2.sh b/pkgs/development/interpreters/guile/setup-hook-2.2.sh
index 73e700bde026..529c163cfefa 100644
--- a/pkgs/development/interpreters/guile/setup-hook-2.2.sh
+++ b/pkgs/development/interpreters/guile/setup-hook-2.2.sh
@@ -1,12 +1,13 @@
 addGuileLibPath () {
-    if test -d "$1/share/guile/site/2.2"
-    then
-        export GUILE_LOAD_PATH="${GUILE_LOAD_PATH}${GUILE_LOAD_PATH:+:}$1/share/guile/site/2.2"
-        export GUILE_LOAD_COMPILED_PATH="${GUILE_LOAD_COMPILED_PATH}${GUILE_LOAD_COMPILED_PATH:+:}$1/share/guile/site/2.2"
-    elif test -d "$1/share/guile/site"
-    then
-        export GUILE_LOAD_PATH="${GUILE_LOAD_PATH}${GUILE_LOAD_PATH:+:}$1/share/guile/site"
-        export GUILE_LOAD_COMPILED_PATH="${GUILE_LOAD_COMPILED_PATH}${GUILE_LOAD_COMPILED_PATH:+:}$1/share/guile/site"
+    local ver=2.2
+    if [[ -d "$1/share/guile/site/$ver" ]]; then
+        addToSearchPath GUILE_LOAD_PATH "$1/share/guile/site/$ver"
+    elif [[ -d "$1/share/guile/site" ]]; then
+        addToSearchPath GUILE_LOAD_PATH "$1/share/guile/site"
+    fi
+
+    if [[ -d "$1/lib/guile/$ver/site-ccache" ]]; then
+        addToSearchPath GUILE_LOAD_COMPILED_PATH "$1/lib/guile/$ver/site-ccache"
     fi
 }
 
