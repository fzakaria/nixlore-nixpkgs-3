From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] makeKDEWrapper: don't build kdesycoca
Date: Wed, 21 Oct 2015 14:31:07 +0000
Message-ID: <10514.patch.a09704f38f22@nixpkgs.nixlore.dev>
In-Reply-To: <10514@nixpkgs.nixlore.dev>
References: <10514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10514/commits/a09704f38f2281007857f5035e43837ae73e35f9
X-GitHub-Login: aborsu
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
