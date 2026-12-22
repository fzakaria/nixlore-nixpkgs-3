From: "bodharma" <bohdan@lesiv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs: start zpool-expand-pools with multi-user.target
Date: Tue, 22 Dec 2026 20:20:20 +0000
Message-ID: <606115.patch.fe24cd1da0e2@nixpkgs.nixlore.dev>
In-Reply-To: <606115@nixpkgs.nixlore.dev>
References: <606115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606115/commits/fe24cd1da0e267203cc518a56f83589fdc745b6e
X-GitHub-Login: bodharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index f2ecde738499..ed227f7e92bf 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -948,7 +948,7 @@ in
         in
         {
           description = "Expand specified ZFS pools";
-          wantedBy = [ "default.target" ];
+          wantedBy = [ "multi-user.target" ];
           after = [ "zfs.target" ];
 
           serviceConfig = {
