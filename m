From: "Alex Biehl" <alex.biehl@target.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add /nix/store to each layer.tar
Date: Wed, 27 Mar 2019 11:11:29 +0000
Message-ID: <58431.patch.096e3cbdec30@nixpkgs.nixlore.dev>
In-Reply-To: <58431@nixpkgs.nixlore.dev>
References: <58431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58431/commits/096e3cbdec300579ad6f46f056e1dc5427617a35
X-GitHub-Login: alexbiehl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be totally consistent with the way Docker builds images we need to
include the /nix/store in the layer tarballs first.
---
 pkgs/build-support/docker/store-path-to-layer.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/docker/store-path-to-layer.sh b/pkgs/build-support/docker/store-path-to-layer.sh
index ff814c1f6130..4cf338b9b252 100755
--- a/pkgs/build-support/docker/store-path-to-layer.sh
+++ b/pkgs/build-support/docker/store-path-to-layer.sh
@@ -9,6 +9,7 @@ layerPath="./layers/$layerNumber"
 echo "Creating layer #$layerNumber for $@"
 
 mkdir -p "$layerPath"
+tar --no-recursion -rf "$layerPath/layer.tar" /nix /nix/store
 tar -rpf "$layerPath/layer.tar" --hard-dereference --sort=name \
     --mtime="@$SOURCE_DATE_EPOCH" \
     --owner=0 --group=0 "$@"
