From: "Robin Bate Boerop" <robin@engineml.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-docker: handle overrides correctly
Date: Sat, 09 Nov 2019 16:30:17 +0000
Message-ID: <73120.patch.9f3597afb2f0@nixpkgs.nixlore.dev>
In-Reply-To: <73120@nixpkgs.nixlore.dev>
References: <73120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73120/commits/9f3597afb2f0f5ef0d9c54f3e58b79dde6dbae00
X-GitHub-Login: robin-engineml
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this change, the `--os` and `--arch` switches are disregarded
for operations involving `skopeo inspect` invocations. This means that,
for example, one cannot fetch Linux images while on macOS.
---
 pkgs/build-support/docker/nix-prefetch-docker | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/docker/nix-prefetch-docker b/pkgs/build-support/docker/nix-prefetch-docker
index 839dc87487a0..fcf2f96329f6 100755
--- a/pkgs/build-support/docker/nix-prefetch-docker
+++ b/pkgs/build-support/docker/nix-prefetch-docker
@@ -38,7 +38,7 @@ get_image_digest(){
         imageTag="latest"
     fi
 
-    skopeo inspect "docker://$imageName:$imageTag" | jq '.Digest' -r
+    skopeo --override-os ${os} --override-arch ${arch} inspect "docker://$imageName:$imageTag" | jq '.Digest' -r
 }
 
 get_name() {
