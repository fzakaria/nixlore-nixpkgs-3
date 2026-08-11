From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/quake3-server: simplify demo baseq3 layout and keep retail docs
Date: Tue, 11 Aug 2026 11:33:19 +0000
Message-ID: <551446.patch.5f646820cfb9@nixpkgs.nixlore.dev>
In-Reply-To: <551446@nixpkgs.nixlore.dev>
References: <551446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551446/commits/5f646820cfb985015e3b73206038d7cb3611c984
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strip the baseq3/ prefix from the default demo content so packages keep the documented top-level .pk3 layout and the original glob-based home setup can be restored. Preserve the retail Quake 3 installation instructions in the option description.
---
 .../modules/services/games/quake3-server.nix  | 28 ++++++++++++++++---
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/games/quake3-server.nix b/nixos/modules/services/games/quake3-server.nix
index 44e6fad8cfe9..87bfe049891a 100644
--- a/nixos/modules/services/games/quake3-server.nix
+++ b/nixos/modules/services/games/quake3-server.nix
@@ -30,9 +30,11 @@ let
 
   home = pkgs.runCommand "quake3-home" { } ''
     mkdir -p $out/.q3a/baseq3
-    for file in $(find -L ${cfg.baseq3} -maxdepth 2 -name '*.pk3'); do
-      ln -s "$file" "$out/.q3a/baseq3/$(basename "$file")"
+
+    for file in ${cfg.baseq3}/*; do
+      ln -s $file $out/.q3a/baseq3/$(basename $file)
     done
+
     ln -s ${configFile} $out/.q3a/baseq3/nix.cfg
   '';
 in
@@ -122,8 +124,12 @@ in
             pkgs.quake3demodata
             pkgs.quake3pointrelease
           ];
+          # The demo packages store their files under `baseq3/`, while
+          # packages passed to this option are expected to have the .pk3
+          # files in the top-level directory.
+          stripPrefix = "/baseq3";
         };
-        defaultText = "Freely redistributable Quake 3 demo data (`pak0`) plus the 1.32 point release files (`pak1`-`pak8`), merged together.";
+        defaultText = literalMD "Freely redistributable Quake 3 demo data (`pak0`) plus the 1.32 point release files (`pak1`-`pak8`), merged together.";
         example = "/var/lib/q3ds";
         description = ''
           Path to the baseq3 files (pak*.pk3). If this is on the nix store (type = package) all .pk3 files should be saved
@@ -132,7 +138,21 @@ in
 
           Defaults to the freely redistributable demo data (pak0) merged
           with the 1.32 point release files (pak1-pak8), so the game runs
-          out of the box without owning a retail copy.
+          out of the box without owning a retail copy. This data has an
+          unfree license, so unfree packages must be allowed (for example
+          with `nixpkgs.config.allowUnfree = true`).
+
+          To use a retail copy of Quake 3 instead, purchase a legitimate copy and change into the installation directory.
+          You can either add all relevant files to the Nix store like this:
+
+          ```sh
+          mkdir /tmp/baseq3
+          cp baseq3/pak*.pk3 /tmp/baseq3
+          nix-store --add-fixed sha256 --recursive /tmp/baseq3
+          ```
+
+          and set this option to the resulting store path, or set this option to a path and copy the baseq3 directory
+          into the .q3a subdirectory of that path.
         '';
       };
     };
