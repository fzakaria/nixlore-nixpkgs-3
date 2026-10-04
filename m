From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/52] nixos: use sshfs-fuse instead of sshfs alias
Date: Sun, 04 Oct 2026 18:44:32 +0000
Message-ID: <570239.patch.ec2e0524c544@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/ec2e0524c544352e513fbc16908a1b588e978735
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (mistral-5-flash)
---
 nixos/doc/manual/configuration/sshfs-file-systems.section.md | 2 +-
 nixos/modules/services/web-apps/zerobyte.nix                 | 4 ++--
 nixos/modules/tasks/filesystems/sshfs.nix                    | 2 +-
 nixos/modules/virtualisation/incus.nix                       | 2 +-
 nixos/tests/locate.nix                                       | 2 +-
 5 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/configuration/sshfs-file-systems.section.md b/nixos/doc/manual/configuration/sshfs-file-systems.section.md
index 948d1321469b..85fbad75b162 100644
--- a/nixos/doc/manual/configuration/sshfs-file-systems.section.md
+++ b/nixos/doc/manual/configuration/sshfs-file-systems.section.md
@@ -8,7 +8,7 @@ It means that if you have SSH access to a machine, no additional setup is needed
 
 ## Interactive mounting {#sec-sshfs-interactive}
 
-In NixOS, SSHFS is packaged as `sshfs`.
+In NixOS, SSHFS is packaged as `sshfs-fuse`.
 Once installed, mounting a directory interactively is simple as running:
 ```ShellSession
 $ sshfs my-user@example.com:/my-dir /mnt/my-dir
diff --git a/nixos/modules/services/web-apps/zerobyte.nix b/nixos/modules/services/web-apps/zerobyte.nix
index 90c386c40db8..8d2d2b6331b2 100644
--- a/nixos/modules/services/web-apps/zerobyte.nix
+++ b/nixos/modules/services/web-apps/zerobyte.nix
@@ -117,10 +117,10 @@ in
         fuse3
         nfs-utils
         openssh
-        sshfs
+        sshfs-fuse
         util-linux
       ];
-      defaultText = lib.literalExpression "with pkgs; [ cifs-utils davfs2 fuse3 nfs-utils openssh sshfs util-linux ]";
+      defaultText = lib.literalExpression "with pkgs; [ cifs-utils davfs2 fuse3 nfs-utils openssh sshfs-fuse util-linux ]";
       description = ''
         Extra packages added to the `PATH` of the Zerobyte service. The
         default contains the tools needed to mount NFS, SMB, WebDAV and SFTP
diff --git a/nixos/modules/tasks/filesystems/sshfs.nix b/nixos/modules/tasks/filesystems/sshfs.nix
index 917ceea7b691..f57a5f933027 100644
--- a/nixos/modules/tasks/filesystems/sshfs.nix
+++ b/nixos/modules/tasks/filesystems/sshfs.nix
@@ -12,6 +12,6 @@
       {
         programs.fuse.enable = true;
 
-        system.fsPackages = [ pkgs.sshfs ];
+        system.fsPackages = [ pkgs.sshfs-fuse ];
       };
 }
diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index e66f6ad87bd2..eebf10c1a1bc 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -62,7 +62,7 @@ let
       skopeo
       squashfs-tools-ng
       squashfs-tools
-      sshfs
+      sshfs-fuse
       swtpm
       systemd
       thin-provisioning-tools
diff --git a/nixos/tests/locate.nix b/nixos/tests/locate.nix
index 012119bdcb2d..9383b3a14154 100644
--- a/nixos/tests/locate.nix
+++ b/nixos/tests/locate.nix
@@ -8,7 +8,7 @@ in
 
   nodes = {
     a = {
-      environment.systemPackages = with pkgs; [ sshfs ];
+      environment.systemPackages = with pkgs; [ sshfs-fuse ];
       virtualisation.fileSystems = {
         "/ssh" = {
           device = "alice@b:/";
