From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] remove prlcc from global systemd services
Date: Wed, 19 Jul 2017 23:09:51 +0000
Message-ID: <27513.patch.2ce30c5b5303@nixpkgs.nixlore.dev>
In-Reply-To: <27513@nixpkgs.nixlore.dev>
References: <27513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27513/commits/2ce30c5b5303e7a4a991bc852669d13d31823c82
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/parallels-guest.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/nixos/modules/virtualisation/parallels-guest.nix b/nixos/modules/virtualisation/parallels-guest.nix
index 604ba2e76ef4..fc0409e9ec77 100644
--- a/nixos/modules/virtualisation/parallels-guest.nix
+++ b/nixos/modules/virtualisation/parallels-guest.nix
@@ -27,7 +27,6 @@ in
   };
 
   config = mkIf config.hardware.parallels.enable {
-
     services.xserver = {
       drivers = singleton
         { name = "prlvideo"; modules = [ prl-tools ]; libPath = [ prl-tools ]; };
@@ -89,14 +88,6 @@ in
       };
     };
 
-    systemd.services.prlcc = {
-      description = "Parallels Control Center";
-      wantedBy = [ "graphical.target" ];
-      serviceConfig = {
-        ExecStart = "${prl-tools}/bin/prlcc";
-      };
-    };
-  
     systemd.user.services = {
       prlcc = {
         description = "Parallels Control Center";
