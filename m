From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/88] nixos/storage: Don't use commonOptions for btrfs
Date: Sun, 25 Dec 2016 06:10:29 +0000
Message-ID: <21403.patch.bdaf7adcbc8b@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/bdaf7adcbc8b8107e0d2756d192e7a29aeb3c380
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTRFS volumes are spanning over a range of physical devices and thus the
size option really doesn't apply here. Neither does it make sense to
have ordering.

In the future however we might want to allow setting a quota for a
particular volume.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/storage.nix b/nixos/modules/tasks/storage.nix
index 1e4c0b46ada9..b0931bc8fa7e 100644
--- a/nixos/modules/tasks/storage.nix
+++ b/nixos/modules/tasks/storage.nix
@@ -134,7 +134,7 @@ let
     };
   };
 
-  btrfsOptions.options = commonOptions // {
+  btrfsOptions.options = {
     devices = mkOption {
       type = types.listOf deviceType;
       description = ''
