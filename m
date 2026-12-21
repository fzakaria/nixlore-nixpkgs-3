From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] vkd3d-proton: src: run git describe cleanly inside postCheckout
Date: Mon, 21 Dec 2026 21:33:48 +0000
Message-ID: <605724.patch.462700400d1c@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/462700400d1c5269293e0ced4efab819e330a917
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git describe in postFetch with implicit leaveDotGit == false saw a dirty repo.
It now sees a clean one in postCheckout, hence the output hash change.
---
 pkgs/by-name/vk/vkd3d-proton/sources.nix | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/vk/vkd3d-proton/sources.nix b/pkgs/by-name/vk/vkd3d-proton/sources.nix
index 3fe7a7ca8b35..0efa64527f0a 100644
--- a/pkgs/by-name/vk/vkd3d-proton/sources.nix
+++ b/pkgs/by-name/vk/vkd3d-proton/sources.nix
@@ -17,21 +17,18 @@
           # More info at `checkout_ref` function in nix-prefetch-git.
           # However, `.git` is a bit nondeterministic (and Git itself makes no
           # guarantees whatsoever).
-          # Then, in order to enhance reproducibility, what we will do here is:
-          #
-          # - Execute the desired Git commands;
-          # - Save the obtained info into files;
-          # - Remove `.git` afterwards.
-          #
+          # Place these Git commands inside postCheckout and don't leave `.git`.
           deepClone = true;
-          postFetch = ''
-            cd $out
+          fetchTags = true;
+          leaveDotGit = false;
+          postCheckout = ''
+            pushd $out
             mkdir -p .nixpkgs-auxfiles/
-            git describe --always --exclude='*' --abbrev=15 --dirty=0 > .nixpkgs-auxfiles/vkd3d_build
-            git describe --always --tags --dirty=+ > .nixpkgs-auxfiles/vkd3d_version
-            find $out -name .git -print0 | xargs -0 rm -fr
+            git describe --always --exclude='*' --abbrev=15 > .nixpkgs-auxfiles/vkd3d_build
+            git describe --always --tags > .nixpkgs-auxfiles/vkd3d_version
+            popd
           '';
-          hash = "sha256-4hhNPs5ZPSPO/Ctinunzz4SsNMVTEFW8jPLWrnHHMxA=";
+          hash = "sha256-BxuvMuV2ol92Z2QxYVLYUDfZtndjshIlZrMKgvK8flw=";
         };
       };
     in
