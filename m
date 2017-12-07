From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow build fails on master
Date: Thu, 07 Dec 2017 18:49:04 +0000
Message-ID: <31492.c350059087@nixpkgs.nixlore.dev>
In-Reply-To: <31492@nixpkgs.nixlore.dev>
References: <31492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31492#issuecomment-350059087
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully built it without cuda support with this patch on top of your tensorflow-new branch:
```patch
From 1eb8b76515e50aad1c7fbc3690f75df19567d418 Mon Sep 17 00:00:00 2001
From: Robin Gloster <mail@glob.in>
Date: Thu, 7 Dec 2017 19:45:17 +0100
Subject: [PATCH] tensorflow: correctly optionalize cuda + fix deps hash

---
 pkgs/development/python-modules/tensorflow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 8b59916f009..fcf6fbfe6e6 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -71,7 +71,7 @@ let
       mkdir -p "$PYTHON_LIB_PATH"
     '';
 
-    NIX_CFLAGS_COMPILE = cudatoolkit.ccFlags;
+    NIX_CFLAGS_COMPILE = lib.optional cudaSupport cudatoolkit.ccFlags;
     NIX_LDFLAGS = lib.optionals cudaSupport [ "-lcublas" "-lcudnn" "-lcuda" "-lcudart" ];
 
     hardeningDisable = [ "all" ];
@@ -89,7 +89,7 @@ let
         rm -rf $bazelOut/external/{bazel_tools,\@bazel_tools.marker,local_*,\@local_*}
       '';
 
-      sha256 = "0sq0a7vsajzqwxgg82xw1q74n7vdq37n9d5z7p0c8gzpmyw7mgc9";
+      sha256 = "10k7i61ya33dcy98i0s7r8f1d4s4rwjl5myfyiyr46skjpzydxdv";
     };
 
     buildAttrs = {
-- 
2.15.0
```
