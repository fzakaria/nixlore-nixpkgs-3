From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/swap: allow using fallocate for swapfiles
Date: Wed, 18 Nov 2026 16:55:18 +0000
Message-ID: <589996.patch.8f8ef57f9bb8@nixpkgs.nixlore.dev>
In-Reply-To: <589996@nixpkgs.nixlore.dev>
References: <589996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589996/commits/8f8ef57f9bb8e13f7fc8d736813c9306c565a9df
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md |  2 +-
 nixos/modules/config/swap.nix        | 29 ++++++++++++++++++++++++++--
 2 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index b79171f41fac..97062059fd3d 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -15,7 +15,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- The `swapDevices.*.allocationMethod` option (default: `"dd"`) can be set to `"fallocate"` to use a potentially faster allocation method for swapfiles on file systems where it does not leave holes.
 
 ## Nixpkgs Library {#sec-nixpkgs-release-27.05-lib}
 
diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index 7dfbb353f860..62b3ad8aa14d 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -202,6 +202,21 @@ let
           internal = true;
         };
 
+        allocationMethod = mkOption {
+          default = "dd";
+          example = "fallocate";
+          type = types.enum [
+            "dd"
+            "fallocate"
+          ];
+          description = ''
+            How the swapfile should be initialized. If "fallocate" and the device is a
+            non-btrfs swapfile, it will use {manpage}`fallocate(1)` instead of {manpage}`dd(1)`
+            to create it. In certain file systems, using "fallocate" may create files with
+            holes, which {manpage}`swapon(8)` will reject.
+          '';
+        };
+
       };
 
       config = {
@@ -313,8 +328,18 @@ in
                     truncate --size 0 "$DEVICE"
                     chattr +C "$DEVICE" 2>/dev/null || true
 
-                    echo "Creating swap file using dd and mkswap."
-                    dd if=/dev/zero of="$DEVICE" bs=1M count=${toString sw.size} status=progress
+                    ${
+                      if sw.allocationMethod == "dd" then
+                        ''
+                          echo "Creating swap file using dd and mkswap."
+                          dd if=/dev/zero of="$DEVICE" bs=1M count=${toString sw.size} status=progress
+                        ''
+                      else
+                        ''
+                          echo "Creating swap file using fallocate and mkswap."
+                          fallocate --posix --length ${toString sw.size}M "$DEVICE"
+                        ''
+                    }
                     ${lib.optionalString (!sw.randomEncryption.enable) "mkswap \"${sw.realDevice}\""}
                   fi
                 fi
