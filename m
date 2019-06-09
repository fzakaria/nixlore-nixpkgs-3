From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixos/tests/os-prober.nix: apply review suggestions
Date: Sun, 09 Jun 2019 18:30:26 +0000
Message-ID: <62904.patch.9a69fab1e315@nixpkgs.nixlore.dev>
In-Reply-To: <62904@nixpkgs.nixlore.dev>
References: <62904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62904/commits/9a69fab1e315f05975a2cc0c573f1ee55258cde4
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/os-prober.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
index 2cfb3f5f690d..eb62dd763122 100644
--- a/nixos/tests/os-prober.nix
+++ b/nixos/tests/os-prober.nix
@@ -51,11 +51,10 @@ let
       options = [ "ro" ];
     };
     nix.binaryCaches = lib.mkForce [ ];
-    nix.extraOptions =
-      ''
+    nix.extraOptions = ''
       hashed-mirrors =
       connect-timeout = 1
-      '';
+    '';
     services.udisks2.enable = lib.mkForce false;
   };
   # /etc/nixos/configuration.nix for the vm
@@ -66,16 +65,15 @@ let
             <nixpkgs/nixos/modules/testing/test-instrumentation.nix>
           ];
     } // (builtins.fromJSON (builtins.readFile ${
-      pkgs.writeText "simpleConfig.json" 
-      (builtins.toJSON simpleConfig)
+      pkgs.writeText "simpleConfig.json" (builtins.toJSON simpleConfig)
     })))
   '';
 in {
   name = "os-prober";
 
   machine = { config, pkgs, ... }: (simpleConfig // {
-    imports = [ ../modules/profiles/installation-device.nix
-                ../modules/profiles/base.nix ];
+      imports = [ ../modules/profiles/installation-device.nix
+                  ../modules/profiles/base.nix ];
       virtualisation.memorySize = 1024;
       # The test cannot access the network, so any packages
       # nixos-rebuild needs must be included in the VM.
