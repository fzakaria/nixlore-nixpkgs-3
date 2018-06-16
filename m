From: "Frank Doepper" <fd@taz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/zfs: mount AFTER import
Date: Sat, 16 Jun 2018 07:29:17 +0000
Message-ID: <42091.patch.15353c2d8f33@nixpkgs.nixlore.dev>
In-Reply-To: <42091@nixpkgs.nixlore.dev>
References: <42091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42091/commits/15353c2d8f3366b5f59458a9f1b8bcb57901ea8e
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 909cbc9f785a2c87bfbff530abef2ce555030934)
---
 nixos/modules/tasks/filesystems/zfs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 78a5f188efa9..0fe820adb1cd 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -429,6 +429,7 @@ in
           {
             requires = services;
             after = services;
+            wantedBy = [ "zfs.target" ];
           };
 
       systemd.targets."zfs".wantedBy = [ "multi-user.target" ];
