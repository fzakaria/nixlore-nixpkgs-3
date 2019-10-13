From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] fixup! qtbase: run setup hook once only
Date: Sun, 13 Oct 2019 18:59:39 +0000
Message-ID: <71089.patch.f43cca7d437f@nixpkgs.nixlore.dev>
In-Reply-To: <71089@nixpkgs.nixlore.dev>
References: <71089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71089/commits/f43cca7d437f6c05e95789e2dd893d1c536499fb
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-5/hooks/qtbase-setup-hook.sh     | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
index 89721221384f..d20a4b2a7ff2 100644
--- a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
@@ -1,10 +1,11 @@
-if [ -n "$__nix_qtbase" -a "$__nix_qtbase" != "@dev@" ]; then
-    echo >&2 "Error: detected mismatched Qt dependencies:"
-    echo >&2 "    @dev@"
-    echo >&2 "    $__nix_qtbase"
-    exit 1
-elif [ -z "$__nix_qtbase" ]; then
-
+if [[ -n "$__nix_qtbase" ]]; then
+    if [[ -a "$__nix_qtbase" != "@dev@" ]]; then
+        echo >&2 "Error: detected mismatched Qt dependencies:"
+        echo >&2 "    @dev@"
+        echo >&2 "    $__nix_qtbase"
+        exit 1
+    fi
+else
 __nix_qtbase="@dev@"
 
 qtPluginPrefix=@qtPluginPrefix@
