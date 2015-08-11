From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.setName: use the different mechanism, fixup texLiveFull
Date: Tue, 11 Aug 2015 16:33:45 +0000
Message-ID: <9203.patch.32a2b929a839@nixpkgs.nixlore.dev>
In-Reply-To: <9203@nixpkgs.nixlore.dev>
References: <9203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9203/commits/32a2b929a8390af25d056f4369b971840b94a4f4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sole user of `setName` didn't support `overrideDerivation`.
---
 lib/meta.nix                    | 3 +--
 pkgs/top-level/all-packages.nix | 5 +++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/lib/meta.nix b/lib/meta.nix
index efd000e5f4ed..ce79d17ba73c 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -20,8 +20,7 @@ rec {
   /* Change the symbolic name of a package for presentation purposes
      (i.e., so that nix-env users can tell them apart).
   */
-  setName = name: drv: drv // {inherit name;};
-
+  setName = name: updateName (_oldName: name);
 
   /* Like `setName', but takes the previous name as an argument.
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 53f2197069aa..5c7382b0392e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14992,9 +14992,10 @@ let
   You need to use texLiveAggregationFun to regenerate, say, ls-R (TeX-related file list)
   Just installing a few packages doesn't work.
   */
-  texLiveAggregationFun = params:
+  texLiveAggregationFun = makeOverridable (params:
     builderDefsPackage (import ../tools/typesetting/tex/texlive/aggregate.nix)
-      ({inherit poppler perl makeWrapper;} // params);
+      ({inherit poppler perl makeWrapper;} // params)
+  );
 
   texDisser = callPackage ../tools/typesetting/tex/disser {};
 
