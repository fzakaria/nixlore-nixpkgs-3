From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] patchPpdFilesHook: patch every element of ppdFileCommands
Date: Sat, 19 Dec 2026 08:04:10 +0000
Message-ID: <604566.patch.fb6f669a287c@nixpkgs.nixlore.dev>
In-Reply-To: <604566@nixpkgs.nixlore.dev>
References: <604566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604566/commits/fb6f669a287c6bd104da5a990c3adaa781bf2ea2
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/pa/patchPpdFilesHook/patch-ppd-hook.sh | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/patchPpdFilesHook/patch-ppd-hook.sh b/pkgs/by-name/pa/patchPpdFilesHook/patch-ppd-hook.sh
index ad86cc7aac50..15e563f9402f 100644
--- a/pkgs/by-name/pa/patchPpdFilesHook/patch-ppd-hook.sh
+++ b/pkgs/by-name/pa/patchPpdFilesHook/patch-ppd-hook.sh
@@ -9,12 +9,14 @@ fixupOutputHooks+=(_patchPpdFileCommands4fixupOutputHooks)
 # directories in order to replace calls to those executables.
 
 _patchPpdFileCommands4fixupOutputHooks () {
-    [[ -n $ppdFileCommands ]]  ||  return 0
+    local -a ppdFileCommandsArray=()
+    concatTo ppdFileCommandsArray ppdFileCommands
+    (( ${#ppdFileCommandsArray[@]} ))  ||  return 0
     if [[ -d $prefix/share/cups/model ]]; then
-        patchPpdFileCommands "$prefix/share/cups/model" $ppdFileCommands
+        patchPpdFileCommands "$prefix/share/cups/model" "${ppdFileCommandsArray[@]}"
     fi
     if [[ -d $prefix/share/ppd ]]; then
-        patchPpdFileCommands "$prefix/share/ppd" $ppdFileCommands
+        patchPpdFileCommands "$prefix/share/ppd" "${ppdFileCommandsArray[@]}"
     fi
 }
 
