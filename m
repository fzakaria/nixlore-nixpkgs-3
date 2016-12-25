From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/88] nixos/storage/disk: Fix wording of allowIncomplete
Date: Sun, 25 Dec 2016 06:10:57 +0000
Message-ID: <21403.patch.9dca14e438a0@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/9dca14e438a0f64319900ba5bd24d2055340ab36
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just remove the redundant "array", because RAID already includes array
in the A.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage/disk.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/storage/disk.nix b/nixos/modules/tasks/storage/disk.nix
index 756e1e557fd7..162117f68056 100644
--- a/nixos/modules/tasks/storage/disk.nix
+++ b/nixos/modules/tasks/storage/disk.nix
@@ -105,8 +105,7 @@ let
       type = types.bool;
       default = false;
       description = ''
-        Allow to match an incomplete device, like for example a degraded RAID
-        array.
+        Allow to match an incomplete device, like for example a degraded RAID.
       '';
     };
   } // lib.mapAttrs (lib.const mkMatcherOption) matchers;
