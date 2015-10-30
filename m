From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] makeKDEWrapper: don't build kdesycoca
Date: Fri, 30 Oct 2015 21:47:30 +0000
Message-ID: <10731.patch.cdbb1360c2c6@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/cdbb1360c2c66b8558e30ba2db12fb17f504c7e4
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-frameworks-5.15/make-kde-wrapper.sh        | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks-5.15/make-kde-wrapper.sh b/pkgs/development/libraries/kde-frameworks-5.15/make-kde-wrapper.sh
index 9996e3cae712..d7f9691a3913 100644
--- a/pkgs/development/libraries/kde-frameworks-5.15/make-kde-wrapper.sh
+++ b/pkgs/development/libraries/kde-frameworks-5.15/make-kde-wrapper.sh
@@ -3,21 +3,11 @@ makeKDEWrapper() {
     local new="$2"
     shift
     shift
-    if [[ -z "$KDE_WRAPPER_IMPURE" ]]; then
-        KSERVICE_BUILD_KDESYCOCA=${KDESYCOCA:+1}
-        makeQtWrapper "$old" "$new" ${KDESYCOCA:+--set KDESYCOCA "$KDESYCOCA"} "$@"
-    else
-        makeQtWrapper "$old" "$new" "$@"
-    fi
+    makeQtWrapper "$old" "$new" "$@"
 }
 
 wrapKDEProgram() {
     local prog="$1"
     shift
-    if [[ -z "$KDE_WRAPPER_IMPURE" ]]; then
-        KSERVICE_BUILD_KDESYCOCA=${KDESYCOCA:+1}
-        wrapQtProgram "$prog" ${KDESYCOCA:+--set KDESYCOCA "$KDESYCOCA"} "$@"
-    else
-        wrapQtProgram "$prog" "$@"
-    fi
+    wrapQtProgram "$prog" "$@"
 }
