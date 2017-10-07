From: "Maarten Hoogendoorn" <maarten@moretea.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix dockerTools.pullImage
Date: Sat, 07 Oct 2017 14:10:26 +0000
Message-ID: <30191.patch.62c679844d6a@nixpkgs.nixlore.dev>
In-Reply-To: <30191@nixpkgs.nixlore.dev>
References: <30191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30191/commits/62c679844d6a20d51577983314c6b6a0cbeda43c
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `docker save` command does include the current timestamp at it's
'outer layer'. By unpacking, resetting the timestamps to 1 and repacking
we can work around this impurity.
---
 pkgs/build-support/docker/pull.nix |  4 ++--
 pkgs/build-support/docker/pull.sh  | 15 ++++++++++++++-
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/docker/pull.nix b/pkgs/build-support/docker/pull.nix
index 5ccd0a41c5e4..c28fb8e9375d 100644
--- a/pkgs/build-support/docker/pull.nix
+++ b/pkgs/build-support/docker/pull.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, docker, vmTools, utillinux, curl, kmod, dhcp, cacert, e2fsprogs }:
+{ stdenv, lib, docker, vmTools, utillinux, curl, kmod, dhcp, cacert, e2fsprogs, jq }:
 let
   nameReplace = name: builtins.replaceStrings ["/" ":"] ["-" "-"] name;
 in
@@ -14,7 +14,7 @@ let
 
       builder = ./pull.sh;
 
-      buildInputs = [ curl utillinux docker kmod dhcp cacert e2fsprogs ];
+      buildInputs = [ curl utillinux docker kmod dhcp cacert e2fsprogs jq ];
 
       outputHashAlgo = "sha256";
       outputHash = sha256;
diff --git a/pkgs/build-support/docker/pull.sh b/pkgs/build-support/docker/pull.sh
index 0b1e9f310ee9..5dc07affc7de 100644
--- a/pkgs/build-support/docker/pull.sh
+++ b/pkgs/build-support/docker/pull.sh
@@ -33,4 +33,17 @@ done
 rm -r $out
 
 docker pull ${imageId}
-docker save ${imageId} > $out
+
+# Save & extract the image. We need to fix the timestamps of the _outer_ layer.
+mkdir archive
+docker save ${imageId} | tar -x -C archive
+
+LAST_LAYER_ID=$(jq '.[0].Layers[-1]' -r < archive/manifest.json | awk -F'/' '{ print $1 }')
+
+# Reset that outer layer's timestamp to 1
+# Use -h to change the symlink in the outer layer to the layer.tar.
+touch -h -t 197001010000.01 archive/$LAST_LAYER_ID{,/*}
+
+# Repackage
+cd archive
+tar -c * > $out
