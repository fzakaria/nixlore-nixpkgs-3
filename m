From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/31] Prepare for a PR
Date: Sun, 12 Apr 2020 20:51:04 +0000
Message-ID: <85103.patch.d0ed3a55666f@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/d0ed3a55666fc834e728f852a9b7780af227df30
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/neowrap.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
index 835f436c725a..9acb17483bb9 100644
--- a/pkgs/build-support/neowrap.nix
+++ b/pkgs/build-support/neowrap.nix
@@ -1,6 +1,5 @@
 { lib
 , symlinkJoin
-, jq
 , makeWrapper
 , extraPkgsByOverride ? []
 }:
@@ -113,16 +112,16 @@ let
         "--prefix ${key} ${sep} ${builtins.concatStringsSep sep value}"
       )
     ) envInfoWithLocal;
-    makeWrapperArgs_ = builtins.trace "makeWrapperArgs is ${(builtins.toJSON makeWrapperArgs)}" makeWrapperArgs;
+    # makeWrapperArgs_ = builtins.trace "makeWrapperArgs is ${(builtins.toJSON makeWrapperArgs)}" makeWrapperArgs;
   in
   symlinkJoin {
     name = "runtime-env";
     paths = pkgList;
 
-    buildInputs = [ jq makeWrapper ];
+    buildInputs = [ makeWrapper ];
     postBuild = ''
       for i in $out/bin/*; do
-        wrapProgram "$i" ${(builtins.concatStringsSep " " makeWrapperArgs_)}
+        wrapProgram "$i" ${(builtins.concatStringsSep " " makeWrapperArgs)}
       done
     '';
   };
