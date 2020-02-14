From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] StevenBlack-hosts: moved hosts in subdirectory
Date: Fri, 14 Feb 2020 13:11:20 +0000
Message-ID: <80113.patch.22258f8f8bbd@nixpkgs.nixlore.dev>
In-Reply-To: <80113@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113/commits/22258f8f8bbd9f20d12cf0759383d6bb55f3c289
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/StevenBlack-hosts.nix   | 8 +++++---
 .../applications/networking/StevenBlack-hosts/default.nix | 4 +++-
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/StevenBlack-hosts.nix b/nixos/modules/services/networking/StevenBlack-hosts.nix
index 1deaad9d9a5e..471fd03c1bc1 100644
--- a/nixos/modules/services/networking/StevenBlack-hosts.nix
+++ b/nixos/modules/services/networking/StevenBlack-hosts.nix
@@ -36,8 +36,10 @@ with lib;
         skipstatichosts = mkDefault true;
       };
 
-      networking.hostFiles = [( pkgs.StevenBlack-hosts.override {
-        inherit (cfg) flags whitelist;
-      })];
+      networking.hostFiles = let
+        hosts = pkgs.StevenBlack-hosts.override {
+          inherit (cfg) flags whitelist;
+        };
+      in [( "${hosts}/share/StevenBlack-hosts/hosts" )];
     };
 }
diff --git a/pkgs/applications/networking/StevenBlack-hosts/default.nix b/pkgs/applications/networking/StevenBlack-hosts/default.nix
index 149d4e995277..b4449768a416 100644
--- a/pkgs/applications/networking/StevenBlack-hosts/default.nix
+++ b/pkgs/applications/networking/StevenBlack-hosts/default.nix
@@ -31,7 +31,9 @@ stdenvNoCC.mkDerivation rec {
     '';
 
   installPhase = ''
-    cp hosts $out
+    odir=$out/share/StevenBlack-hosts
+    mkdir -p $odir
+    cp {.,$odir}/hosts
   '';
 
   meta = with lib;{
