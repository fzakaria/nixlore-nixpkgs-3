From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/88] nixos/tests/storage: Switch to using --json
Date: Sun, 25 Dec 2016 06:10:53 +0000
Message-ID: <21403.patch.cd8a05c2917e@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/cd8a05c2917e22525fe7c4305cb27214641bfd43
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest version of nixpart no longer needs XML nor do we now need to
gather the various option definitions from within the NixOS test but we
simply use config.system.build.nixpart-spec, which is the resulting JSON
file we need to pass to nixpart.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/tests/storage.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/nixos/tests/storage.nix b/nixos/tests/storage.nix
index 90da8bd47419..54decd3fe801 100644
--- a/nixos/tests/storage.nix
+++ b/nixos/tests/storage.nix
@@ -11,13 +11,9 @@ let
         pkgs.nixpart pkgs.file pkgs.btrfs-progs pkgs.xfsprogs pkgs.lvm2
       ];
       virtualisation.emptyDiskImages = [ 4096 4096 ];
-      environment.etc."storage.xml".text = let
-        config = (import ../lib/eval-config.nix {
-          modules = pkgs.lib.singleton attrs.config;
-        }).config;
-      in builtins.toXML {
-        inherit (config) storage fileSystems swapDevices;
-      };
+      environment.etc."nixpart.json".source = (import ../lib/eval-config.nix {
+        modules = pkgs.lib.singleton attrs.config;
+      }).config.system.build.nixpart-spec;
     };
 
     testScript = ''
@@ -51,7 +47,7 @@ let
       }
 
       sub nixpart {
-        $machine->succeed('nixpart -v --xml /etc/storage.xml >&2');
+        $machine->succeed('nixpart -v --json /etc/nixpart.json >&2');
         ensureSanity;
       }
 
@@ -94,7 +90,7 @@ let
             die;
           }
           # Try to remount with nixpart
-          $machine->succeed("nixpart -vm --xml /etc/storage.xml");
+          $machine->succeed("nixpart -vm --json /etc/nixpart.json");
           ensureMountPoint("/mnt");
           # Check if our beloved canaries are dead
           chomp $canaries;
