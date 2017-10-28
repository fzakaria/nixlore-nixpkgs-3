From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] [HACK] ld-wrapper: Pass -rpath-link as well
Date: Sat, 28 Oct 2017 00:06:59 +0000
Message-ID: <30882.patch.e305c2f4cb08@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/e305c2f4cb084ac3cdcb56e33dbdd78c4f3910fe
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably only do this when cross-compiling.
---
 pkgs/build-support/bintools-wrapper/ld-wrapper.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
index 991ed0fe263c..5d9f9416cdb6 100644
--- a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
@@ -170,7 +170,7 @@ if [ "$NIX_@infixSalt@_DONT_SET_RPATH" != 1 ]; then
                 # should be found in a later directory, so we add all
                 # directories that contain any of the libraries to rpath.
                 rpaths["$dir"]=1
-                extraAfter+=(-rpath "$dir")
+                extraAfter+=(-rpath "$dir" -rpath-link "$dir")
                 break
             fi
         done
