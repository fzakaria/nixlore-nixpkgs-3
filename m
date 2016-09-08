From: "Peter Pickford" <git@netremedies.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildImage: fix add / to end of source cp to resolve any softlinks
Date: Thu, 08 Sep 2016 09:50:20 +0000
Message-ID: <18426.patch.d55ce90b7451@nixpkgs.nixlore.dev>
In-Reply-To: <18426@nixpkgs.nixlore.dev>
References: <18426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18426/commits/d55ce90b745160a0230a1151389fa61b6bbae33e
X-GitHub-Login: ppickfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

multiple packages can then copy into the same directory preventing an
error
---
 pkgs/build-support/docker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 4c5378ea73f3..0d17ce6cf73a 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -165,7 +165,7 @@ EOF
       if [ -n "$contents" ]; then
         echo Adding contents
         for c in $contents; do
-          cp -drf $c/* layer/
+          cp -drf $c/*/ layer/
           chmod -R ug+w layer/
         done
       fi
@@ -193,7 +193,7 @@ EOF
       preMount = lib.optionalString (contents != null) ''
         echo Adding contents
         for c in ${builtins.toString contents}; do
-          cp -drf $c/* layer/
+          cp -drf $c/*/ layer/
           chmod -R ug+w layer/
         done
       '';
