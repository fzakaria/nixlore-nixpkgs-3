From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/88] nixos/tests/storage: Don't always check /mnt
Date: Sun, 25 Dec 2016 06:10:59 +0000
Message-ID: <21403.patch.1531442588c1@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/1531442588c148b79cd73f9e57799c061dec21f8
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far we checked whether /mnt is a valid mountpoint during invocation
of remountAndCheck. Now since we have the "matchers" sub test, we no
longer have anything mounted directly in /mnt, so it doesn't make sense
to check it unconditionally.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/tests/storage.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/storage.nix b/nixos/tests/storage.nix
index 43cc6f181b5b..a7398a644a83 100644
--- a/nixos/tests/storage.nix
+++ b/nixos/tests/storage.nix
@@ -93,7 +93,6 @@ let
           }
           # Try to remount with nixpart
           $machine->succeed('nixpart -vm --json /etc/nixpart.json >&2');
-          ensureMountPoint("/mnt");
           # Check if our beloved canaries are dead
           chomp $canaries;
           $machine->nest("Checking canaries:", sub {
@@ -172,6 +171,7 @@ in pkgs.lib.mapAttrs mkStorageTest {
       ensureNoPartition("vdb6");
       ensureNoPartition("vdc1");
       remountAndCheck;
+      ensureMountPoint("/mnt");
       ensureMountPoint("/mnt/boot");
       ensureMountPoint("/mnt/nix");
     '';
@@ -222,6 +222,7 @@ in pkgs.lib.mapAttrs mkStorageTest {
       ensureNoPartition("vdb3");
       ensureNoPartition("vdc3");
       remountAndCheck;
+      ensureMountPoint("/mnt");
     '';
   };
 
@@ -263,6 +264,7 @@ in pkgs.lib.mapAttrs mkStorageTest {
       ensurePartition("boot", "f2fs");
       ensurePartition("root", "f2fs");
       remountAndCheck;
+      ensureMountPoint("/mnt");
       ensureMountPoint("/mnt/boot", "f2fs");
     '';
   };
@@ -325,6 +327,7 @@ in pkgs.lib.mapAttrs mkStorageTest {
       ensureNoPartition("vdc4");
       ensureNoPartition("md2");
       remountAndCheck;
+      ensureMountPoint("/mnt");
       ensureMountPoint("/mnt/boot");
     '';
   };
@@ -396,6 +399,7 @@ in pkgs.lib.mapAttrs mkStorageTest {
       ensurePartition("/dev/nixos/root", "ext4");
 
       remountAndCheck;
+      ensureMountPoint("/mnt");
       ensureMountPoint("/mnt/boot");
     '';
   };
