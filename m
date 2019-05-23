From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/80] Mount and swap as runit services
Date: Thu, 23 May 2019 20:55:16 +0000
Message-ID: <61972.patch.4fb435ccc8af@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/4fb435ccc8aff99ed1ee849a5bcfb0ece5918247
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/swap.nix           |  8 ++++++++
 nixos/modules/system/boot/runit-lib.nix |  4 ++--
 nixos/modules/tasks/filesystems.nix     | 15 +++++++++++++++
 3 files changed, 25 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index fed3fa3bc7c8..3eff7b6d834b 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -171,6 +171,14 @@ in
       (isYes "SWAP")
     ];
 
+    runit.services.swap = {
+      name = "swap";
+      script = ''
+        ${pkgs.utillinux}/bin/swapon -ae
+      '';
+      requires = [ "udev" ];
+    };
+
     # Create missing swapfiles.
     # FIXME: support changing the size of existing swapfiles.
     systemd.services =
diff --git a/nixos/modules/system/boot/runit-lib.nix b/nixos/modules/system/boot/runit-lib.nix
index 4df856e41b12..d54d8bb50e00 100644
--- a/nixos/modules/system/boot/runit-lib.nix
+++ b/nixos/modules/system/boot/runit-lib.nix
@@ -143,8 +143,8 @@ let bin = lib.getBin runit;
           fi
 
           if [ -n "$finishScriptPath" ]; then
-            mv "$finishScriptPath" "$out/check"
-            chmod +x "$out/check"
+            mv "$finishScriptPath" "$out/finish"
+            chmod +x "$out/finish"
           fi
 
           if [ -n "$enableLogging" ] && [ -n "$logScriptPath" ]; then
diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index b3690fad1a6a..927da30f0446 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -256,6 +256,21 @@ in
         )}
       '';
 
+    runit.services.mounts = {
+      script = ''
+        exec ${pkgs.utillinux}/bin/mount -a
+      '';
+      stop = ''
+        if [ "$1" == "0" ]; then
+          exec ${pkgs.inotifyTools}/bin/inotifywait /etc/fstab
+        else
+          >&2 echo '[ init ] retrying mounts'
+          exec ${pkgs.coreutils}/bin/sleep 5
+        fi
+      '';
+      requires = [ "udev" ];
+    };
+
     # Provide a target that pulls in all filesystems.
     systemd.targets.fs =
       { description = "All File Systems";
