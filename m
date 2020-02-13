From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dockerTools: fix export
Date: Thu, 13 Feb 2020 22:41:32 +0000
Message-ID: <80068.patch.fa0cc611ff8a@nixpkgs.nixlore.dev>
In-Reply-To: <80068@nixpkgs.nixlore.dev>
References: <80068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80068/commits/fa0cc611ff8ae49efd76e2ed7700a2cdef5707c4
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 4bda4d2a5c23..2d327a9426dd 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -280,9 +280,13 @@ rec {
         '');
     in
     runCommand name { } ''
-      mkdir -p $out
       cd ${result}
-      cp layer.tar json VERSION $out
+      if [ -e json ] && [ -e VERSION ] ; then
+        mkdir -p $out
+        cp layer.tar json VERSION $out
+      else
+        cp layer.tar $out
+      fi
     '';
 
   exportImage = { name ? fromImage.name, fromImage, fromImageName ? null, fromImageTag ? null, diskSize ? 1024 }:
@@ -291,7 +295,7 @@ rec {
 
       postMount = ''
         echo "Packing raw image..."
-        tar -C mnt --hard-dereference --sort=name --mtime="@$SOURCE_DATE_EPOCH" -cf $out .
+        tar -C mnt --hard-dereference --sort=name --mtime="@$SOURCE_DATE_EPOCH" -cf $out/layer.tar .
       '';
     };
 
