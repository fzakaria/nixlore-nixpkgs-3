From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] unittestCheckHook: reformat
Date: Fri, 29 May 2026 05:29:02 +0000
Message-ID: <525430.patch.d330abb1ec77@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430/commits/d330abb1ec77b3d6242ef9eea5c54b7d19927595
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/hooks/unittest-check-hook.sh       | 30 +++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
index 151ea81cf134..ba71a2f57f34 100644
--- a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
@@ -4,28 +4,28 @@
 echo "Sourcing unittest-check-hook"
 
 unittestCheckPhase() {
-    echo "Executing unittestCheckPhase"
-    runHook preCheck
+  echo "Executing unittestCheckPhase"
+  runHook preCheck
 
-    local -a flagsArray=()
+  local -a flagsArray=()
 
-    # Compatibility layer to the obsolete unittestFlagsArray
-    if [[ -z "${dontUseUnittestDiscover-}" ]]; then
-      flagsArray+=("discover")
-    fi
+  # Compatibility layer to the obsolete unittestFlagsArray
+  if [[ -z "${dontUseUnittestDiscover-}" ]]; then
+    flagsArray+=("discover")
+  fi
 
-    eval "flagsArray+=(${unittestFlagsArray[*]-})"
+  eval "flagsArray+=(${unittestFlagsArray[*]-})"
 
-    concatTo flagsArray unittestFlags
+  concatTo flagsArray unittestFlags
 
-    echoCmd 'unittest flags' "${flagsArray[@]}"
-    @pythonCheckInterpreter@ -m unittest "${flagsArray[@]}"
+  echoCmd 'unittest flags' "${flagsArray[@]}"
+  @pythonCheckInterpreter@ -m unittest "${flagsArray[@]}"
 
-    runHook postCheck
-    echo "Finished executing unittestCheckPhase"
+  runHook postCheck
+  echo "Finished executing unittestCheckPhase"
 }
 
 if [[ -z "${dontUseUnittestCheck-}" ]] && [[ -z "${installCheckPhase-}" ]]; then
-    echo "Using unittestCheckPhase"
-    appendToVar preDistPhases unittestCheckPhase
+  echo "Using unittestCheckPhase"
+  appendToVar preDistPhases unittestCheckPhase
 fi
