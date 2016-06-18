From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] setup.sh: eval curPhase
Date: Sat, 18 Jun 2016 19:30:56 +0000
Message-ID: <16315.patch.0d77e06687b8@nixpkgs.nixlore.dev>
In-Reply-To: <16315@nixpkgs.nixlore.dev>
References: <16315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16315/commits/0d77e06687b8c93cee325f0e244650cbedd455a7
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 3f9d58f5ab8a..4b61342b77af 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -866,6 +866,21 @@ showPhaseHeader() {
     esac
 }
 
+# Evaluate the variable named $name if it exists, otherwise the
+# function named $name.
+evalPhase() {
+    local name=$1
+    local source=$NIX_BUILD_TOP/eval/$name
+
+    # source exists?
+    if [ -n "${!name}" ]; then
+        mkdir -p "$(dirname "$source")"
+        echo "${!name}" > "$source"
+        source "$source"
+    else # call the function
+        "$name"
+    fi
+}
 
 genericBuild() {
     if [ -n "$buildCommand" ]; then
@@ -896,9 +911,7 @@ genericBuild() {
         showPhaseHeader "$curPhase"
         dumpVars
 
-        # Evaluate the variable named $curPhase if it exists, otherwise the
-        # function named $curPhase.
-        eval "${!curPhase:-$curPhase}"
+        evalPhase "$curPhase"
 
         if [ "$curPhase" = unpackPhase ]; then
             cd "${sourceRoot:-.}"
