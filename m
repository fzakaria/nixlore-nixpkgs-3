From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools.buildImage.runAsRoot: preserve layers ordering at image unpacking
Date: Tue, 12 Mar 2019 11:07:30 +0000
Message-ID: <57505.patch.fe6860800b1e@nixpkgs.nixlore.dev>
In-Reply-To: <57505@nixpkgs.nixlore.dev>
References: <57505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57505/commits/fe6860800b1e3729e6d05968f788c2b0eb7f8a01
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch preserves the ordering of layers of a parent image when the
image is unpacked.

Fixes #55290
---
 pkgs/build-support/docker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 8d47f1570138..6efb447e1424 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -200,7 +200,7 @@ rec {
       # Unpack all of the parent layers into the image.
       lowerdir=""
       extractionID=0
-      for layerTar in $(cat layer-list); do
+      for layerTar in $(tac layer-list); do
         echo "Unpacking layer $layerTar"
         extractionID=$((extractionID + 1))
 
