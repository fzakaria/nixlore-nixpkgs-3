From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix bzr prefetcher on darwin
Date: Sat, 21 Jun 2014 17:37:42 +0000
Message-ID: <3037.patch.400b94e12046@nixpkgs.nixlore.dev>
In-Reply-To: <3037@nixpkgs.nixlore.dev>
References: <3037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3037/commits/400b94e120462f9d6b503e38baa3e4d52917986d
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/nix-prefetch-scripts/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
index 8f5e7c4a544c..bb0d717a5a2e 100644
--- a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
+++ b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, makeWrapper, git, subversion, mercurial, bazaar, cvs, unzip, curl }:
+{ stdenv, makeWrapper, git, subversion, mercurial, bazaar, cvs, unzip, curl, gnused }:
 
 stdenv.mkDerivation {
   name = "nix-prefetch-scripts";
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
       cp $src $out/bin/$name;
       for dep in ''${@:3}; do
         local exe=$dep/bin;
-        local wrapArgs="$wrapArgs --suffix PATH : $exe"
+        local wrapArgs="$wrapArgs --prefix PATH : $exe"
       done
       wrapProgram $out/bin/$name $wrapArgs
     }
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
     copyScript "hg" ${../../../build-support/fetchhg/nix-prefetch-hg} ${mercurial}
     copyScript "git" ${../../../build-support/fetchgit/nix-prefetch-git} ${git}
     copyScript "svn" ${../../../build-support/fetchsvn/nix-prefetch-svn} ${subversion}
-    copyScript "bzr" ${../../../build-support/fetchbzr/nix-prefetch-bzr} ${bazaar}
+    copyScript "bzr" ${../../../build-support/fetchbzr/nix-prefetch-bzr} ${bazaar} ${gnused}
     copyScript "cvs" ${../../../build-support/fetchcvs/nix-prefetch-cvs} ${cvs}
     copyScript "zip" ${./nix-prefetch-zip} ${unzip} ${curl}
   '';
