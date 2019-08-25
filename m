From: "Alex Rice" <alexrice999@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/36] environment.etc change type: dconf.nix
Date: Sun, 25 Aug 2019 18:40:57 +0000
Message-ID: <67458.patch.7c896311a775@nixpkgs.nixlore.dev>
In-Reply-To: <67458@nixpkgs.nixlore.dev>
References: <67458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67458/commits/7c896311a77574a91bbca0ecc28b89765b199484
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/dconf.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
index eeebc3558bdf..d6218e205532 100644
--- a/nixos/modules/programs/dconf.nix
+++ b/nixos/modules/programs/dconf.nix
@@ -5,8 +5,7 @@ with lib;
 let
   cfg = config.programs.dconf;
 
-  mkDconfProfile = name: path:
-    { source = path; target = "dconf/profile/${name}"; };
+  mkDconfProfile = name: path: nameValuePair "dconf/profile/${name}" { source = path; };
 
 in
 {
@@ -29,8 +28,7 @@ in
   ###### implementation
 
   config = mkIf (cfg.profiles != {} || cfg.enable) {
-    environment.etc = optionals (cfg.profiles != {})
-      (mapAttrsToList mkDconfProfile cfg.profiles);
+    environment.etc = mapAttrs' mkDconfProfile cfg.profiles;
 
     services.dbus.packages = [ pkgs.gnome3.dconf ];
 
