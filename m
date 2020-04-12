From: "Greg Price" <gnprice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] stdenv: adapt strip hook to structured attrs
Date: Sun, 12 Apr 2020 00:44:30 +0000
Message-ID: <85042.patch.aba2bcb2c1af@nixpkgs.nixlore.dev>
In-Reply-To: <85042@nixpkgs.nixlore.dev>
References: <85042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85042/commits/aba2bcb2c1afe70a3f9ab06220fa994bdf018797
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This takes care of the handling of stripDebugList, stripDebugFlags,
stripAllList, and stripAllFlags.
---
 pkgs/build-support/setup-hooks/strip.sh | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/strip.sh b/pkgs/build-support/setup-hooks/strip.sh
index f5fa9378fd7e..57e270053d3d 100644
--- a/pkgs/build-support/setup-hooks/strip.sh
+++ b/pkgs/build-support/setup-hooks/strip.sh
@@ -23,14 +23,23 @@ _doStrip() {
         if [[ "${dontStrip-}" || "${flag-}" ]] || ! type -f "${stripCmd-}" 2>/dev/null
         then continue; fi
 
-        stripDebugList=${stripDebugList:-lib lib32 lib64 libexec bin sbin}
+        # TODO(structured-attrs): This doesn't work correctly if one of
+        #   the items in strip*List or strip*Flags contains a space,
+        #   even with structured attrs enabled.  This is OK for now
+        #   because very few packages set any of these, and it doesn't
+        #   affect any of them.
+        #
+        #   After __structuredAttrs = true is universal, come back and
+        #   push arrays all the way through this logic.
+
+        stripDebugList=${stripDebugList[*]:-lib lib32 lib64 libexec bin sbin}
         if [ -n "$stripDebugList" ]; then
-            stripDirs "$stripCmd" "$stripDebugList" "${stripDebugFlags:--S}"
+            stripDirs "$stripCmd" "$stripDebugList" "${stripDebugFlags[*]:--S}"
         fi
 
-        stripAllList=${stripAllList:-}
+        stripAllList=${stripAllList[*]:-}
         if [ -n "$stripAllList" ]; then
-            stripDirs "$stripCmd" "$stripAllList" "${stripAllFlags:--s}"
+            stripDirs "$stripCmd" "$stripAllList" "${stripAllFlags[*]:--s}"
         fi
     done
 }
