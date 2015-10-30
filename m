From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] kf514.extra-cmake-modules: add makeKDEWrapper
Date: Fri, 30 Oct 2015 21:46:37 +0000
Message-ID: <10731.patch.1c8c5a127870@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/1c8c5a12787024f8ec2693d5ffb3cdbfc05196f6
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extra-cmake-modules/setup-hook.sh               | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/kde-frameworks-5.14/extra-cmake-modules/setup-hook.sh b/pkgs/development/libraries/kde-frameworks-5.14/extra-cmake-modules/setup-hook.sh
index ce9aafb90e85..83ffcc93935a 100644
--- a/pkgs/development/libraries/kde-frameworks-5.14/extra-cmake-modules/setup-hook.sh
+++ b/pkgs/development/libraries/kde-frameworks-5.14/extra-cmake-modules/setup-hook.sh
@@ -1,4 +1,15 @@
+makeKDEWrapper() {
+    KSERVICE_BUILD_KDESYCOCA=${KDESYCOCA:+1}
+    local old="$1"
+    local new="$2"
+    shift
+    shift
+    makeQtWrapper "$old" "$new" ${KDESYCOCA:+--set KDESYCOCA "$KDESYCOCA"} "$@"
+}
+
 wrapKDEProgram() {
     KSERVICE_BUILD_KDESYCOCA=${KDESYCOCA:+1}
-    wrapQtProgram "$1" ${KDESYCOCA:+--set KDESYCOCA "$KDESYCOCA"} "$@"
+    local prog="$1"
+    shift
+    wrapQtProgram "$prog" ${KDESYCOCA:+--set KDESYCOCA "$KDESYCOCA"} "$@"
 }
