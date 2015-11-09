From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] makeQtWrapper: always wrap impurely
Date: Mon, 09 Nov 2015 12:43:39 +0000
Message-ID: <10918.patch.22471e4979ee@nixpkgs.nixlore.dev>
In-Reply-To: <10918@nixpkgs.nixlore.dev>
References: <10918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10918/commits/22471e4979ee948ad95c39accf0a7ff64be7d267
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5a2c45427b391a6ac4431db8cb49563d2dc624ca)

Resolve plasma-5.4/plasma-workspace conflict by dropping the change
(doesn't exist in release-15.09 branch).
---
 .../libraries/qt-5/5.5/make-qt-wrapper.sh     | 36 ++++++-------------
 1 file changed, 10 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/5.5/make-qt-wrapper.sh b/pkgs/development/libraries/qt-5/5.5/make-qt-wrapper.sh
index f4f13833b8d0..156d794af7ff 100644
--- a/pkgs/development/libraries/qt-5/5.5/make-qt-wrapper.sh
+++ b/pkgs/development/libraries/qt-5/5.5/make-qt-wrapper.sh
@@ -8,19 +8,11 @@ addQtDependency() {
 wrapQtProgram() {
     local prog="$1"
     shift
-    if [[ -n "$QT_WRAPPER_IMPURE" ]]; then
-        wrapProgram "$prog" \
-            --prefix QT_PLUGIN_PATH : "$QT_PLUGIN_PATH" \
-            --prefix QML_IMPORT_PATH : "$QML_IMPORT_PATH" \
-            --prefix QML2_IMPORT_PATH : "$QML2_IMPORT_PATH" \
-            "$@"
-    else
-        wrapProgram "$prog" \
-            --set QT_PLUGIN_PATH "$QT_PLUGIN_PATH" \
-            --set QML_IMPORT_PATH "$QML_IMPORT_PATH" \
-            --set QML2_IMPORT_PATH "$QML2_IMPORT_PATH" \
-            "$@"
-    fi
+    wrapProgram "$prog" \
+        --prefix QT_PLUGIN_PATH : "$QT_PLUGIN_PATH" \
+        --prefix QML_IMPORT_PATH : "$QML_IMPORT_PATH" \
+        --prefix QML2_IMPORT_PATH : "$QML2_IMPORT_PATH" \
+        "$@"
 }
 
 makeQtWrapper() {
@@ -28,19 +20,11 @@ makeQtWrapper() {
     local new="$2"
     shift
     shift
-    if [[ -n "$QT_WRAPPER_IMPURE" ]]; then
-        makeWrapper "$old" "$new" \
-            --prefix QT_PLUGIN_PATH : "$QT_PLUGIN_PATH" \
-            --prefix QML_IMPORT_PATH : "$QML_IMPORT_PATH" \
-            --prefix QML2_IMPORT_PATH : "$QML2_IMPORT_PATH" \
-            "$@"
-    else
-        makeWrapper "$old" "$new" \
-            --set QT_PLUGIN_PATH "$QT_PLUGIN_PATH" \
-            --set QML_IMPORT_PATH "$QML_IMPORT_PATH" \
-            --set QML2_IMPORT_PATH "$QML2_IMPORT_PATH" \
-            "$@"
-    fi
+    makeWrapper "$old" "$new" \
+        --prefix QT_PLUGIN_PATH : "$QT_PLUGIN_PATH" \
+        --prefix QML_IMPORT_PATH : "$QML_IMPORT_PATH" \
+        --prefix QML2_IMPORT_PATH : "$QML2_IMPORT_PATH" \
+        "$@"
 }
 
 # cannot use addToSearchPath because these directories may not exist yet
