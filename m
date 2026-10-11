From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/btrfs: add Deric-W to maintainers
Date: Sun, 11 Oct 2026 00:17:29 +0000
Message-ID: <572642.patch.c50f41e88dab@nixpkgs.nixlore.dev>
In-Reply-To: <572642@nixpkgs.nixlore.dev>
References: <572642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572642/commits/c50f41e88dabc069ec7124b3c5d54f39328bad94
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/btrfs.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
index b83f6f12af5d..f8345773e0de 100644
--- a/nixos/modules/tasks/filesystems/btrfs.nix
+++ b/nixos/modules/tasks/filesystems/btrfs.nix
@@ -92,6 +92,10 @@ let
 in
 
 {
+  meta.maintainers = with lib.maintainers; [
+    Deric-W
+  ];
+
   options = {
     services.btrfs.autoBalance = {
       enable = mkEnableOption "regular btrfs balance";
