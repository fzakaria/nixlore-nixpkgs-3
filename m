From: "Tom McLaughlin" <pyro777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Preserve environment variables from base image in Docker buildImage
Date: Mon, 19 Nov 2018 08:31:29 +0000
Message-ID: <50690.patch.b80d93509cb1@nixpkgs.nixlore.dev>
In-Reply-To: <50690@nixpkgs.nixlore.dev>
References: <50690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50690/commits/b80d93509cb1b7efa2667ed2b7e11dedd4c45068
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 890f64a9d3b1..bfb755888e7c 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -673,6 +673,13 @@ rec {
         if [[ -n "$fromImage" ]]; then
           echo "Unpacking base image..."
           tar -C image -xpf "$fromImage"
+
+          # Grab the base image config for later
+          if [[ -f image/manifest.json ]]; then
+            fromImageConfigPath=$(cat image/manifest.json | jq -r ".[0].Config")
+            fromImageConfig=$(cat image/$fromImageConfigPath)
+          fi
+
           # Do not import the base image configuration and manifest
           chmod a+w image image/*.json
           rm -f image/*.json
@@ -743,7 +750,14 @@ rec {
         mv temp image/$layerID
 
         # Create image json and image manifest
+        # Set the rootfs
         imageJson=$(cat ${baseJson} | jq ". + {\"rootfs\": {\"diff_ids\": [], \"type\": \"layers\"}}")
+        # Prepend the environment variables from the base image, if provided
+        if [[ -n "$fromImageConfig" ]]; then
+          fromImageEnv=$(echo "$fromImageConfig" | jq ".config.Env // []")
+          imageJson=$(echo "$imageJson" | jq ".config.Env |= $fromImageEnv + .")
+        fi
+
         manifestJson=$(jq -n "[{\"RepoTags\":[\"$imageName:$imageTag\"]}]")
         currentID=$layerID
         while [[ -n "$currentID" ]]; do
