From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Remove &&s in preStart
Date: Thu, 27 Apr 2017 16:44:12 +0000
Message-ID: <25271.patch.c235287c4de1@nixpkgs.nixlore.dev>
In-Reply-To: <25271@nixpkgs.nixlore.dev>
References: <25271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25271/commits/c235287c4de12479bde13c1e073320ae14325996
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/tahoe.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/tahoe.nix b/nixos/modules/services/network-filesystems/tahoe.nix
index 2be50d8492d0..e3b539a91e84 100644
--- a/nixos/modules/services/network-filesystems/tahoe.nix
+++ b/nixos/modules/services/network-filesystems/tahoe.nix
@@ -242,9 +242,9 @@ in
             };
             preStart = ''
               if [ ! -d "${lib.escapeShellArg nodedir}" ]; then
-                mkdir -p /var/db/tahoe-lafs &&
+                mkdir -p /var/db/tahoe-lafs 
                 tahoe create-introducer "${lib.escapeShellArg nodedir}"
-              fi &&
+              fi 
 
               # Tahoe has created a predefined tahoe.cfg which we must now
               # scribble over.
@@ -342,9 +342,9 @@ in
             };
             preStart = ''
               if [ ! -d "${lib.escapeShellArg nodedir}" ]; then
-                mkdir -p /var/db/tahoe-lafs &&
+                mkdir -p /var/db/tahoe-lafs
                 tahoe create-node --hostname=localhost "${lib.escapeShellArg nodedir}"
-              fi &&
+              fi
 
               # Tahoe has created a predefined tahoe.cfg which we must now
               # scribble over.
