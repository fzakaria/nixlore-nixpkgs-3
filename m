From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/geoclue2: set location.provider to geoclue2"
Date: Wed, 01 Apr 2020 07:10:22 +0000
Message-ID: <83933.patch.9f2bfe89dc0a@nixpkgs.nixlore.dev>
In-Reply-To: <83933@nixpkgs.nixlore.dev>
References: <83933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83933/commits/9f2bfe89dc0ab14bb4891bbac6aa48902cb71385
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f8a78afd5c65a1919bd92754761e3470cf02194c.
---
 nixos/modules/services/desktops/geoclue2.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
index e2ce399896fb..542b2ead4104 100644
--- a/nixos/modules/services/desktops/geoclue2.nix
+++ b/nixos/modules/services/desktops/geoclue2.nix
@@ -182,8 +182,6 @@ in
   ###### implementation
   config = mkIf cfg.enable {
 
-    location.provider = "geoclue2";
-
     environment.systemPackages = [ package ];
 
     services.dbus.packages = [ package ];
