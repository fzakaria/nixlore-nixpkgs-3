From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dockerTools.pullImage: use imageDigest
Date: Sun, 17 Sep 2017 19:32:46 +0000
Message-ID: <29505.patch.46be68eed0ce@nixpkgs.nixlore.dev>
In-Reply-To: <29505@nixpkgs.nixlore.dev>
References: <29505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29505/commits/46be68eed0ce4f254cded9876997040f40feb11a
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Docker provides the "image digest" which is an immutable image
identifier (unlike image name and tag).
It now has to be specified to pull an image.

Note Docker supports URI such as imageName:imageTag@imageDigest however
this is not yet supported by Skopeo:
"Docker references with both a tag and digest are currently not supported"
---
 pkgs/build-support/docker/default.nix  | 14 ++++++++++----
 pkgs/build-support/docker/examples.nix |  2 +-
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 8a7b362bd5ed..c864bb70f9ad 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -30,20 +30,26 @@ rec {
     inherit pkgs buildImage pullImage shadowSetup;
   };
 
+  # To find the digest of an image, you can use skopeo:
+  # skopeo inspect docker://docker.io/nixos/nix:1.11 | jq -r '.Digest'
   pullImage =
     let
       nameReplace = name: builtins.replaceStrings ["/" ":"] ["-" "-"] name;
     in
-      # For simplicity we only support sha256.
-      { imageName, imageTag ? "latest", imageId ? "${imageName}:${imageTag}"
-      , sha256, name ? (nameReplace "docker-image-${imageName}-${imageTag}.tar") }:
+      { imageName, imageDigest, sha256
+      # The tag is only used at Docker image loading (to set a tag),
+      # ie. it is not used to pull the image since it is not supported
+      # by Skopeo yet.
+      , imageTag ? "latest"
+      , name ? (nameReplace "docker-image-${imageName}-${imageDigest}.tar") }:
       runCommand name {
         impureEnvVars=pkgs.stdenv.lib.fetchers.proxyImpureEnvVars;
         outputHashMode="flat";
         outputHashAlgo="sha256";
         outputHash=sha256;
       }
-      "${pkgs.skopeo}/bin/skopeo copy docker://${imageId} docker-archive://$out:${imageId}";
+      # fixme: use docker://${imageName}:${imageTag}@${imageDigest} when supported by Skopeo
+      "${pkgs.skopeo}/bin/skopeo copy docker://${imageName}@${imageDigest} docker-archive://$out:${imageName}:${imageTag}";
 
   # We need to sum layer.tar, not a directory, hence tarsum instead of nix-hash.
   # And we cannot untar it, because then we cannot preserve permissions ecc.
diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
index aead53f6f7d1..fc235bc56e1a 100644
--- a/pkgs/build-support/docker/examples.nix
+++ b/pkgs/build-support/docker/examples.nix
@@ -86,7 +86,7 @@ rec {
   nix = pullImage {
     imageName = "nixos/nix";
     imageTag = "1.11";
-    # this hash will need change if the tag is updated at docker hub
+    imageDigest = "sha256:20d9485b25ecfd89204e843a962c1bd70e9cc6858d65d7f5fadc340246e2116b";
     sha256 = "18xvcnl0yvj9kfi5bkimrhhjaa8xhm3jhshh2xd7c0sbfrmfqzvi";
   };
 
