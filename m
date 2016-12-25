From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 82/88] nixos/tests/storage/matchers: Remove labels
Date: Sun, 25 Dec 2016 06:11:13 +0000
Message-ID: <21403.patch.528c6ac8eac7@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/528c6ac8eac74abe0fe7a5798608344408118bee
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We no longer need to use labels now that every file system gets assigned
an UUID in latest nixpart.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/tests/storage.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/tests/storage.nix b/nixos/tests/storage.nix
index da14447d8d1a..32457df58c30 100644
--- a/nixos/tests/storage.nix
+++ b/nixos/tests/storage.nix
@@ -459,9 +459,6 @@ in pkgs.lib.mapAttrs mkStorageTest {
         name = "/${name}";
         value.storage = "disk.${name}";
         value.fsType = "ext4";
-        # We need to add a label here, because things like UUIDs and labels
-        # that were created before the partitioning step are no longer present.
-        value.label = name;
       }) 8);
     };
 
