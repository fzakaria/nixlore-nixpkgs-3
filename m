From: "Tom Bereknyei" <tom@rebelliondefense.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Conditional to support pulled images
Date: Tue, 17 Dec 2019 06:07:49 +0000
Message-ID: <75810.patch.df372b48d350@nixpkgs.nixlore.dev>
In-Reply-To: <75810@nixpkgs.nixlore.dev>
References: <75810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75810/commits/df372b48d350482a1659ebb25993fe9b149f7c1d
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index fc2ed2993226..6f36dd424297 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -751,14 +751,16 @@ rec {
         mkdir image
         if [[ -n "$fromImage" ]]; then
           echo "Unpacking base image..."
-          ln -snf $fromImage/image/* image/.
-          cp $fromImage/baseFiles baseFiles
-          cp --remove-destination $fromImage/image/manifest.json image/manifest.json
-          chmod +w baseFiles
-
-          echo $fromImage
+          if [[ -d $fromImage ]]; then
+            ln -snf $fromImage/image/* image/.
+            cp $fromImage/baseFiles baseFiles
+            cp --remove-destination $fromImage/image/manifest.json image/manifest.json
+            chmod +w baseFiles
+          else
+            tar -C image -xpf "$fromImage"
+          fi
 
-          cat $fromImage/image/manifest.json  | jq -r '.[0].Layers | .[]' > layer-list
+          cat image/manifest.json  | jq -r '.[0].Layers | .[]' > layer-list
 
           # Do not import the base image configuration and manifest
           rm -f image/*.json
