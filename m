From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/88] nixos/tests/storage/ext: Fix check of boot sector
Date: Sun, 25 Dec 2016 06:10:31 +0000
Message-ID: <21403.patch.8ec55bf596d8@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/8ec55bf596d863db9e7c340479d744f9facc658b
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was a typo I did in the first implementation and we really want to
check for the existance of a MBR on /dev/vdb instead of /dev/vdb4.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/tests/storage.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/storage.nix b/nixos/tests/storage.nix
index 8759a06490fa..5ed1d6ddb64e 100644
--- a/nixos/tests/storage.nix
+++ b/nixos/tests/storage.nix
@@ -164,7 +164,7 @@ in pkgs.lib.mapAttrs mkStorageTest {
       ensurePartition("swap", "swap");
       ensurePartition("nix", "ext3");
       ensurePartition("root", "ext4");
-      ensurePartition("/dev/vdb4", "boot sector");
+      ensurePartition("/dev/vdb", "boot sector");
       ensureNoPartition("vdb6");
       ensureNoPartition("vdc1");
       remountAndCheck;
