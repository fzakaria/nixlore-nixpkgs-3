From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haredo: read target lists with concatTo
Date: Mon, 21 Dec 2026 11:06:06 +0000
Message-ID: <605443.patch.48f0d69e7ae7@nixpkgs.nixlore.dev>
In-Reply-To: <605443@nixpkgs.nixlore.dev>
References: <605443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605443/commits/48f0d69e7ae767fcb47f2411c80de311287852e4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ha/haredo/setup-hook.sh | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ha/haredo/setup-hook.sh b/pkgs/by-name/ha/haredo/setup-hook.sh
index 44eb453087db..62edf186f2ab 100644
--- a/pkgs/by-name/ha/haredo/setup-hook.sh
+++ b/pkgs/by-name/ha/haredo/setup-hook.sh
@@ -1,8 +1,9 @@
 haredoBuildPhase() {
     runHook preBuild
 
-    local buildTargets jobs
-    read -ra buildTargets <<<"${haredoBuildTargets-}"
+    local -a buildTargets=()
+    local jobs
+    concatTo buildTargets haredoBuildTargets
     echoCmd "haredo build targets" "${buildTargets[@]}"
     if [[ ! -v enableParallelBuilding || -n "${enableParallelBuilding-}" ]]; then
         jobs="${NIX_BUILD_CORES}"
@@ -15,11 +16,11 @@ haredoBuildPhase() {
 haredoCheckPhase() {
     runHook preCheck
 
-    local checkTargets jobs
+    local -a checkTargets=()
+    local jobs
 
-    if [[ -n "${haredoCheckTargets:-}" ]]; then
-        read -ra checkTargets <<<"${haredoCheckTargets}"
-    else
+    concatTo checkTargets haredoCheckTargets
+    if (( ${#checkTargets[@]} == 0 )); then
         for dofile in "check.do" "test.do"; do
             [[ -r "${dofile}" ]] && {
                 checkTargets=("${dofile%".do"}")
@@ -28,7 +29,7 @@ haredoCheckPhase() {
         done
     fi
 
-    if [[ -z "${checkTargets:-}" ]]; then
+    if (( ${#checkTargets[@]} == 0 )); then
         printf -- 'haredoCheckPhase ERROR: no check targets were found' 1>&2
         exit 1
     else
@@ -45,8 +46,9 @@ haredoCheckPhase() {
 haredoInstallPhase() {
     runHook preInstall
 
-    local installTargets jobs
-    read -ra installTargets <<<"${haredoInstallTargets:-"install"}"
+    local -a installTargets=()
+    local jobs
+    concatTo installTargets haredoInstallTargets=install
     echoCmd "haredo install targets" "${installTargets[@]}"
     if [[ ! -v enableParallelInstalling || -n "${enableParallelInstalling-}" ]]; then
         jobs="${NIX_BUILD_CORES}"
