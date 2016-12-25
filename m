From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/88] nixos/tests/storage/matchers: Assign labels
Date: Sun, 25 Dec 2016 06:11:00 +0000
Message-ID: <21403.patch.5ccda7bde6d1@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/5ccda7bde6d119cae1393f0f5110560bd3ce8f35
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're basically destroying the initial information that's relevant for
the matchers to actually match the corresponding devices, so we need
those labels to find the newly created dummy ext4 file systems again.

This also makes the definitions for fileSystems less redundant, because
we now generate it using listToAttrs and genList.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/tests/storage.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/storage.nix b/nixos/tests/storage.nix
index a7398a644a83..374de1594d98 100644
--- a/nixos/tests/storage.nix
+++ b/nixos/tests/storage.nix
@@ -450,14 +450,18 @@ in pkgs.lib.mapAttrs mkStorageTest {
         disk.match8.match.physicalPos = 9;    # vdi
       };
 
-      fileSystems."/match1" = { storage = "disk.match1"; fsType = "ext4"; };
-      fileSystems."/match2" = { storage = "disk.match2"; fsType = "ext4"; };
-      fileSystems."/match3" = { storage = "disk.match3"; fsType = "ext4"; };
-      fileSystems."/match4" = { storage = "disk.match4"; fsType = "ext4"; };
-      fileSystems."/match5" = { storage = "disk.match5"; fsType = "ext4"; };
-      fileSystems."/match6" = { storage = "disk.match6"; fsType = "ext4"; };
-      fileSystems."/match7" = { storage = "disk.match7"; fsType = "ext4"; };
-      fileSystems."/match8" = { storage = "disk.match8"; fsType = "ext4"; };
+      # This basically creates a bunch of filesystem option definitions for
+      # match1 to match8.
+      fileSystems = builtins.listToAttrs (builtins.genList (idx: let
+        name = "match${toString (idx + 1)}";
+      in {
+        name = "/${name}";
+        value.storage = "disk.${name}";
+        value.fsType = "ext4";
+        # We need to add a label here, because things like UUIDs and labels
+        # that were created before the partitioning step are no longer present.
+        value.label = name;
+      }) 8);
     };
 
     testScript = ''
