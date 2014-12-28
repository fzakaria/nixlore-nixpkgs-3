From: "Luke Clifton" <ltclifton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] Added btsync group to btsync user
Date: Sun, 28 Dec 2014 09:44:44 +0000
Message-ID: <5487.patch.fabcc2cf7b98@nixpkgs.nixlore.dev>
In-Reply-To: <5487@nixpkgs.nixlore.dev>
References: <5487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5487/commits/fabcc2cf7b98608424da4d2031f826af88b547a2
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/btsync.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/btsync.nix b/nixos/modules/services/networking/btsync.nix
index 7ddc9e1045e4..f1bf5a5e3f9c 100644
--- a/nixos/modules/services/networking/btsync.nix
+++ b/nixos/modules/services/networking/btsync.nix
@@ -246,6 +246,7 @@ in
       home            = "/var/lib/btsync";
       createHome      = true;
       uid             = config.ids.uids.btsync;
+      group           = "btsync";
     };
 
     systemd.services.btsync = with pkgs; {
