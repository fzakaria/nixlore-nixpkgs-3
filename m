From: "Andrew Cann" <shum@canndrew.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] trezord: update with joachifm's suggestions
Date: Mon, 23 Jan 2017 12:39:59 +0000
Message-ID: <22054.patch.4286beae9bcb@nixpkgs.nixlore.dev>
In-Reply-To: <22054@nixpkgs.nixlore.dev>
References: <22054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22054/commits/4286beae9bcb6a009134e155a52477ad8c0e87da
X-GitHub-Login: canndrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/trezord.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/hardware/trezord.nix b/nixos/modules/services/hardware/trezord.nix
index 4d8fc14f8196..38d0a3a1d752 100644
--- a/nixos/modules/services/hardware/trezord.nix
+++ b/nixos/modules/services/hardware/trezord.nix
@@ -35,7 +35,7 @@ in {
       description = "TREZOR Bridge";
       after = [ "systemd-udev-settle.service" "network.target" ];
       wantedBy = [ "multi-user.target" ];
-      path = [ pkgs.trezord ];
+      path = [];
       serviceConfig = {
         Type = "simple";
         ExecStart = "${pkgs.trezord}/bin/trezord -f";
@@ -43,15 +43,12 @@ in {
       };
     };
 
-    users.extraUsers = singleton {
-      name = "trezord";
+    users.users.trezord = {
       group = "trezord";
       description = "Trezor bridge daemon user";
     };
 
-    users.extraGroups = singleton {
-      name = "trezord";
-    };
+    users.groups.trezord = {};
   };
 }
 
