From: "Sebastian Jordan" <sebastian.jordan.mail@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools: Fix pullImage with sandboxing enabled
Date: Mon, 25 Sep 2017 14:42:12 +0000
Message-ID: <29777.patch.f2c58c4ddc97@nixpkgs.nixlore.dev>
In-Reply-To: <29777@nixpkgs.nixlore.dev>
References: <29777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29777/commits/f2c58c4ddc97ba24ed239edb770d88d5df16b3f7
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When pulling images with skopeo, we have to disable certificate
validation, because certificate authorities don't seem to be available
in nix builders.  This shouldn't be a problem though because we check
the sha checksum after downloading the image anyway.
---
 pkgs/build-support/docker/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 843d6d6b5ddb..f2f5aca15d1c 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -45,7 +45,12 @@ rec {
         outputHashAlgo="sha256";
         outputHash=sha256;
       }
-      "${pkgs.skopeo}/bin/skopeo copy docker://${imageId} docker-archive://$out:${imageId}";
+      ''
+        ${pkgs.skopeo}/bin/skopeo copy \
+            docker://${imageId} \
+            docker-archive://$out:${imageId} \
+            --src-tls-verify=false
+      '';
 
   # We need to sum layer.tar, not a directory, hence tarsum instead of nix-hash.
   # And we cannot untar it, because then we cannot preserve permissions ecc.
