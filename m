From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/swap: allow using mkswap for swapfiles
Date: Wed, 18 Nov 2026 16:55:18 +0000
Message-ID: <589996.patch.9a38de3cb3ae@nixpkgs.nixlore.dev>
In-Reply-To: <589996@nixpkgs.nixlore.dev>
References: <589996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589996/commits/9a38de3cb3aea5e6abe2afe2275b8b1a1ed9fd5b
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md |  2 ++
 nixos/modules/config/swap.nix        | 29 +++++++++++++++++++++++++---
 2 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index e3c10aaa8fb9..bb6ba827d6e5 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -98,6 +98,8 @@
 
 - `opsdroid`'s optional dependencies for connectors, databases and parsers have been moved to `optional-dependencies`
 
+- The `swapDevices.*.allocationMethod` option (default: `"dd"`) can be set to `"mkswap"` to use a potentially faster allocation method for swapfiles.
+
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
 
 ## Nixpkgs Library {#sec-nixpkgs-release-27.05-lib}
diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index 7dfbb353f860..81c6d1a21509 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -202,6 +202,19 @@ let
           internal = true;
         };
 
+        allocationMethod = mkOption {
+          default = "dd";
+          example = "mkswap";
+          type = types.enum [
+            "dd"
+            "mkswap"
+          ];
+          description = ''
+            Which command to use to initialize the swapfile. If "mkswap", it will
+            use {manpage}`mkswap(8)`. Defaults to {manpage}`dd(1)`.
+          '';
+        };
+
       };
 
       config = {
@@ -313,9 +326,19 @@ in
                     truncate --size 0 "$DEVICE"
                     chattr +C "$DEVICE" 2>/dev/null || true
 
-                    echo "Creating swap file using dd and mkswap."
-                    dd if=/dev/zero of="$DEVICE" bs=1M count=${toString sw.size} status=progress
-                    ${lib.optionalString (!sw.randomEncryption.enable) "mkswap \"${sw.realDevice}\""}
+                    ${
+                      if sw.allocationMethod == "dd" then
+                        ''
+                          echo "Creating swap file using dd and mkswap."
+                          dd if=/dev/zero of="$DEVICE" bs=1M count=${toString sw.size} status=progress
+                          ${lib.optionalString (!sw.randomEncryption.enable) "mkswap \"${sw.realDevice}\""}
+                        ''
+                      else
+                        ''
+                          echo "Creating swap file using mkswap."
+                          mkswap --size ${toString sw.size}M --file "$DEVICE"
+                        ''
+                    }
                   fi
                 fi
               ''}
