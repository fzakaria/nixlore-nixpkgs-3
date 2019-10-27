From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] pytest-check-hoo: fix array quoting
Date: Sun, 27 Oct 2019 10:50:13 +0000
Message-ID: <72074.patch.ef6447d4077e@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/ef6447d4077e7691555927fe6cb5eaa119dda142
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/pytest-check-hook.sh            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
index 18f05b6d218c..8c0e44083cf2 100644
--- a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
@@ -19,7 +19,7 @@ function _concatSep {
 
 function _pytestComputeDisabledTestsString () {
     declare -a tests
-    local tests=($1)
+    local tests=("$@")
     local prefix="not "
     prefixed=( "${tests[@]/#/$prefix}" )
     result=$(_concatSep "and" prefixed)
@@ -32,7 +32,7 @@ function pytestCheckPhase() {
 
     # Compose arguments
     args=" -m pytest"
-    if [ -n "$disabledTests" ]; then
+    if [[ -n "${disabledTests[@]-}" ]]; then
         disabledTestsString=$(_pytestComputeDisabledTestsString "${disabledTests[@]}")
       args+=" -k \""$disabledTestsString"\""
     fi
