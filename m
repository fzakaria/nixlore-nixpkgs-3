From: "Luke Clifton" <ltclifton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] added group
Date: Sun, 28 Dec 2014 09:44:45 +0000
Message-ID: <5487.patch.5866a9df035f@nixpkgs.nixlore.dev>
In-Reply-To: <5487@nixpkgs.nixlore.dev>
References: <5487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5487/commits/5866a9df035f8cbfe05379e771793ff493517389
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/btsync.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/btsync.nix b/nixos/modules/services/networking/btsync.nix
index f1bf5a5e3f9c..da8564774e6a 100644
--- a/nixos/modules/services/networking/btsync.nix
+++ b/nixos/modules/services/networking/btsync.nix
@@ -249,6 +249,10 @@ in
       group           = "btsync";
     };
 
+    users.extraGroups = [
+      { name = "btsync";
+      }];
+
     systemd.services.btsync = with pkgs; {
       description = "Bittorrent Sync Service";
       wantedBy    = [ "multi-user.target" ];
