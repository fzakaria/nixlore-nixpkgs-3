From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] stdenv: run pre/post hooks automatically
Date: Tue, 20 Oct 2026 10:27:35 +0000
Message-ID: <576327.patch.e16da2a8c63b@nixpkgs.nixlore.dev>
In-Reply-To: <576327@nixpkgs.nixlore.dev>
References: <576327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576327/commits/e16da2a8c63b208d3fa81e0b33f63daa39f76910
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: NixOS/nixpkgs#175605
---
 pkgs/stdenv/generic/setup.sh | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index eed3f63d6144..84723ea67046 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -195,12 +195,26 @@ _logHook() {
 ######################################################################
 # Hook handling.
 
+# Keep track if pre/post hook was already run, so whether the package uses
+# explicit "runHook" or not, hook runs exactly one. In rare cases when
+# derivation needs to skip particular hook or run it multiple times, it can
+# manipulate this hashmap directly.
+declare -A runHookDone
+
 # Run all hooks with the specified name in the order in which they
 # were added, stopping if any fails (returns a non-zero exit
 # code). The hooks for <hookName> are the shell function or variable
 # <hookName>, and the values of the shell array ‘<hookName>Hooks’.
 runHook() {
     local hookName="$1"
+    if [[ "$hookName" =~ ^(pre|post)[a-zA-Z] ]]; then
+        if [[ -v runHookDone[$hookName] ]] ; then
+            echo >&2 "ignoring duplicate 'runHook $hookName' call. Explicit runHook in package definitions are deprecated since #576327."
+            return 0
+        fi
+        runHookDone[$hookName]=1
+    fi
+
     shift
     local hooksSlice="${hookName%Hook}Hooks[@]"
 
@@ -1758,10 +1772,14 @@ runPhase() {
     local startTime endTime
     startTime=$(date +"%s")
 
+    [[ "$curPhase" =~ ^(.*)Phase$ ]] && runHook "pre${BASH_REMATCH[1]^}"
+
     # Evaluate the variable named $curPhase if it exists, otherwise the
     # function named $curPhase.
     eval "${!curPhase:-$curPhase}"
 
+    [[ "$curPhase" =~ ^(.*)Phase$ ]] && runHook "post${BASH_REMATCH[1]^}"
+
     endTime=$(date +"%s")
 
     showPhaseFooter "$curPhase" "$startTime" "$endTime"
