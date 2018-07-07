From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools.buildImage: passthru image name and tag
Date: Sat, 07 Jul 2018 09:29:19 +0000
Message-ID: <43135.patch.fa9ee59bf47b@nixpkgs.nixlore.dev>
In-Reply-To: <43135@nixpkgs.nixlore.dev>
References: <43135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43135/commits/fa9ee59bf47bbc38bfa4925c6c9ce1fde52ef70c
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Image name and tag are sometimes needed to refer to image from configuration
and represent an indentifier that developer requested for a docker image.
This commit exposes image name, image tag and full image name
using passthru.
---
 pkgs/build-support/docker/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index ff45cf81d7e5..7fe5742a5aaa 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -467,7 +467,7 @@ rec {
                   contents keepContentsDirlinks runAsRoot diskSize
                   extraCommands;
         };
-      result = runCommand "docker-image-${baseName}.tar.gz" {
+      result = runCommand "docker-image-${baseName}.tar.gz" rec {
         buildInputs = [ jshon pigz coreutils findutils jq ];
         # Image name and tag must be lowercase
         imageName = lib.toLower name;
@@ -476,6 +476,9 @@ rec {
         layerClosure = writeReferencesToFile layer;
         passthru.buildArgs = args;
         passthru.layer = layer;
+        passthru.image.name = imageName;
+        passthru.image.tag = imageTag;
+        passthru.image.fullName = "${imageName}:${imageTag}";
       } ''
         ${lib.optionalString (tag == null) ''
           outName="$(basename "$out")"
