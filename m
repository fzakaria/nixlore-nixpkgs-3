From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] setup.sh: show backtrace on bash error
Date: Sat, 18 Jun 2016 19:30:55 +0000
Message-ID: <16315.patch.13fc39f3a645@nixpkgs.nixlore.dev>
In-Reply-To: <16315@nixpkgs.nixlore.dev>
References: <16315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16315/commits/13fc39f3a6457c421502cf1d3734d622cf675d4d
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 39 ++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 07e9983f4f62..3f9d58f5ab8a 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -2,6 +2,7 @@
 # vim: sw=4 et
 set -e
 set -o pipefail
+set -o errtrace
 
 : ${outputs:=out}
 
@@ -106,6 +107,44 @@ closeNest() {
 ######################################################################
 # Error handling.
 
+# Shows the backtrace from the caller or caller <distance>
+#
+# Needs the `set -o errtrace` setting to work properly.
+#
+# Usage: printBacktrace [distance]
+printBacktrace() {
+    local i=${1:-0}
+    while ((i++)); do
+        local src=${BASH_SOURCE[$i]}
+        local lineno=${BASH_LINENO[(( i - 1 ))]}
+        local func=${FUNCNAME[$i]}
+
+        # Done
+        [[ -z $src ]] && return
+
+        echo "$src:$lineno $func()"
+    done
+}
+
+# Is invoked whenever the script exits with a status > 0
+#
+# This can't be handled by exitHandler because the backtrace gets messed-up.
+errorHandler() {
+    local exitCode=$?
+    trap - ERR
+
+    # Only show the backtrace if we don't ignore the errors
+    if [ -z "$succeedOnFailure" ]; then
+        echo "---------[ backtrace ]---------"
+        printBacktrace 1
+        echo "-------------------------------"
+    fi
+
+    exit $exitCode
+}
+trap errorHandler ERR
+
+# Is invoked whenever the script exits
 exitHandler() {
     exitCode=$?
     set +e
