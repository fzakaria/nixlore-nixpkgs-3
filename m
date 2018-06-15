From: "Frank Doepper" <fd@taz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs: mount AFTER import
Date: Fri, 15 Jun 2018 19:01:41 +0000
Message-ID: <42077.patch.673ecfcbaa0e@nixpkgs.nixlore.dev>
In-Reply-To: <42077@nixpkgs.nixlore.dev>
References: <42077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42077/commits/673ecfcbaa0e0a2e64ec06f6f51c7e6234e512ef
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index c54cfd4e1aa6..b8a420b7d745 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -431,6 +431,7 @@ in
           {
             requires = services;
             after = services;
+            wantedBy = [ "zfs.target" ];
           };
 
       systemd.targets."zfs".wantedBy = [ "multi-user.target" ];
