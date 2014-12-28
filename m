From: "Luke Clifton" <ltclifton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Change umask
Date: Sun, 28 Dec 2014 09:44:46 +0000
Message-ID: <5487.patch.5fdd6f6a66b8@nixpkgs.nixlore.dev>
In-Reply-To: <5487@nixpkgs.nixlore.dev>
References: <5487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5487/commits/5fdd6f6a66b8b474bee09d2ee5e2a27565199ef8
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/btsync.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/btsync.nix b/nixos/modules/services/networking/btsync.nix
index da8564774e6a..ddceaa13d7ba 100644
--- a/nixos/modules/services/networking/btsync.nix
+++ b/nixos/modules/services/networking/btsync.nix
@@ -257,6 +257,7 @@ in
       description = "Bittorrent Sync Service";
       wantedBy    = [ "multi-user.target" ];
       after       = [ "network.target" ];
+      UMask       = "0002";
       serviceConfig = {
         Restart   = "on-abort";
         User      = "btsync";
