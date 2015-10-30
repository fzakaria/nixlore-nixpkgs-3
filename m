From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] makeKDEWrapper: allow impure wrappers
Date: Fri, 30 Oct 2015 21:47:22 +0000
Message-ID: <10731.patch.300b5eb7edcd@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/300b5eb7edcd887681c96a7a015340d92c05adc5
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-frameworks-5.15/make-kde-wrapper.sh      | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks-5.15/make-kde-wrapper.sh b/pkgs/development/libraries/kde-frameworks-5.15/make-kde-wrapper.sh
index 83ffcc93935a..9996e3cae712 100644
--- a/pkgs/development/libraries/kde-frameworks-5.15/make-kde-wrapper.sh
+++ b/pkgs/development/libraries/kde-frameworks-5.15/make-kde-wrapper.sh
@@ -1,15 +1,23 @@
 makeKDEWrapper() {
-    KSERVICE_BUILD_KDESYCOCA=${KDESYCOCA:+1}
     local old="$1"
     local new="$2"
     shift
     shift
-    makeQtWrapper "$old" "$new" ${KDESYCOCA:+--set KDESYCOCA "$KDESYCOCA"} "$@"
+    if [[ -z "$KDE_WRAPPER_IMPURE" ]]; then
+        KSERVICE_BUILD_KDESYCOCA=${KDESYCOCA:+1}
+        makeQtWrapper "$old" "$new" ${KDESYCOCA:+--set KDESYCOCA "$KDESYCOCA"} "$@"
+    else
+        makeQtWrapper "$old" "$new" "$@"
+    fi
 }
 
 wrapKDEProgram() {
-    KSERVICE_BUILD_KDESYCOCA=${KDESYCOCA:+1}
     local prog="$1"
     shift
-    wrapQtProgram "$prog" ${KDESYCOCA:+--set KDESYCOCA "$KDESYCOCA"} "$@"
+    if [[ -z "$KDE_WRAPPER_IMPURE" ]]; then
+        KSERVICE_BUILD_KDESYCOCA=${KDESYCOCA:+1}
+        wrapQtProgram "$prog" ${KDESYCOCA:+--set KDESYCOCA "$KDESYCOCA"} "$@"
+    else
+        wrapQtProgram "$prog" "$@"
+    fi
 }
