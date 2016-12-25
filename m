From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/88] nixos/tests/blivet: Fix typo in comment
Date: Sun, 25 Dec 2016 06:10:20 +0000
Message-ID: <21403.patch.ccbee460da2c@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/ccbee460da2c875a04602c63e886b45fd11821da
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the volume_key _binary_ not the volume_key "something" :-)

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/tests/blivet.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/blivet.nix b/nixos/tests/blivet.nix
index e5fa676c8be2..fdfd163f6e49 100644
--- a/nixos/tests/blivet.nix
+++ b/nixos/tests/blivet.nix
@@ -103,8 +103,8 @@ in {
     extraSystemDeps = [
       # For generating test escrow certificates
       pkgs.nssTools
-      # While libblockdev is linked against volume_key,
-      # the tests require the 'volume_key' to be in PATH.
+      # While libblockdev is linked against volume_key, the
+      # tests require the 'volume_key' binary to be in PATH.
       pkgs.volume_key
     ];
   };
