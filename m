From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/tests/btrfs: add Deric-W to maintainers
Date: Sun, 11 Oct 2026 00:17:32 +0000
Message-ID: <572642.patch.0883cdabcd76@nixpkgs.nixlore.dev>
In-Reply-To: <572642@nixpkgs.nixlore.dev>
References: <572642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572642/commits/0883cdabcd76945fc396a0809d52987805cc6c15
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/btrfs.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/tests/btrfs.nix b/nixos/tests/btrfs.nix
index 5c14bfd04801..43b3827fbdfa 100644
--- a/nixos/tests/btrfs.nix
+++ b/nixos/tests/btrfs.nix
@@ -2,6 +2,9 @@
 {
   autobalance = runTest {
     name = "btrfs-autobalance";
+    meta.maintainers = with pkgs.lib.maintainers; [
+      Deric-W
+    ];
 
     nodes.machine = { ... }: {
       virtualisation.emptyDiskImages = [ 128 ];
@@ -68,6 +71,9 @@
 
   autoscrub = runTest {
     name = "btrfs-autoscrub";
+    meta.maintainers = with pkgs.lib.maintainers; [
+      Deric-W
+    ];
 
     nodes.machine =
       { ... }:
