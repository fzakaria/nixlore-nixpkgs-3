From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dockerTools.streamLayeredImage: Add uid/gid support
Date: Fri, 31 Jan 2020 19:07:21 +0000
Message-ID: <78967.patch.6c8eb1317acc@nixpkgs.nixlore.dev>
In-Reply-To: <78967@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967/commits/6c8eb1317acce962020004d9339722c7b7b97895
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also readds support for those arguments to buildLayeredImage, which
was removed in 560201da661a4c916d0732e3bab8a77084485659
---
 pkgs/build-support/docker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 0c9d4f110ada..fda7923fbc05 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -738,7 +738,7 @@ rec {
     # created date be the time of building.
     created ? "1970-01-01T00:00:01Z",
     # Optional bash script to run on the files prior to fixturizing the layer.
-    extraCommands ? "",
+    extraCommands ? "", gid ? 0, uid ? 0,
     # We pick 100 to ensure there is plenty of room for extension. I
     # believe the actual maximum is 128.
     maxLayers ? 100
@@ -770,7 +770,7 @@ rec {
           mkdir $out
 
           tar \
-            --owner 0 --group 0 --mtime "@$SOURCE_DATE_EPOCH" \
+            --owner ${toString uid} --group ${toString gid} --mtime "@$SOURCE_DATE_EPOCH" \
             --hard-dereference \
             -C old_out \
             -cf $out/layer.tar .
