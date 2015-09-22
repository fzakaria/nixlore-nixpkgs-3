From: "Bryan Gardiner" <bog@khumba.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: make fstab owner/user/users mount options assert setuid mount/umount
Date: Tue, 22 Sep 2015 05:59:25 +0000
Message-ID: <9998.patch.5b3f0bef5200@nixpkgs.nixlore.dev>
In-Reply-To: <9998@nixpkgs.nixlore.dev>
References: <9998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9998/commits/5b3f0bef520056ac7a895bc751f65ff614428652
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, the fstab flags will be present, but the mounting abilities
won't be granted to non-root users.  Fixes #9848.
---
 nixos/modules/tasks/filesystems.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 4409bd4cc8c3..239f06a75685 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -134,6 +134,22 @@ in
 
   config = {
 
+    assertions = [
+      { assertion =
+          any (fs: [] != intersectLists (splitString "," fs.options)
+                                        [ "owner" "user" "users" ])
+              fileSystems
+          -> all (x: elem x config.security.setuidPrograms)
+                 [ "mount" "umount" ];
+        message = ''
+          The fstab "owner", "user", and "users" options require "mount" and "umount"
+          to be setuid.  Please add the following to your system configuration:
+
+              security.setuidPrograms = [ "mount" "umount" ];
+        '';
+      }
+    ];
+
     boot.supportedFilesystems = map (fs: fs.fsType) fileSystems;
 
     # Add the mount helpers to the system path so that `mount' can find them.
