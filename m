From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools: only try to remove non-overlayfs dirs
Date: Fri, 15 Apr 2016 11:51:06 +0000
Message-ID: <14720.patch.eaecc12929be@nixpkgs.nixlore.dev>
In-Reply-To: <14720@nixpkgs.nixlore.dev>
References: <14720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14720/commits/eaecc12929bec33935202d463fa759a2a20666d5
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 4d200538 made a common condition where the mnt/nix directory
would appear in the overlayfs, an rmdir in the `postMount` hook would
then fail during a `runAsRoot` layer.

Fixes #14710.
---
 pkgs/build-support/docker/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 1a7ed88223b9..1c662cbbd362 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -204,9 +204,17 @@ EOF
         mount --rbind /sys mnt/sys
         mount --rbind /nix/store mnt/nix/store
 
+        rmdirChecked() {
+          for dir in "$@"; do
+            if [ $(stat -f "$dir" -c "%T") != "overlayfs" ]; then
+              rmdir --ignore-fail-on-non-empty "$dir"
+            fi
+          done
+        }
+
         unshare -imnpuf --mount-proc chroot mnt ${runAsRootScript}
         umount -R mnt/dev mnt/sys mnt/nix/store
-        rmdir --ignore-fail-on-non-empty mnt/dev mnt/proc mnt/sys mnt/nix/store mnt/nix
+        rmdirChecked mnt/dev mnt/proc mnt/sys mnt/nix/store mnt/nix
       '';
  
       postUmount = ''
