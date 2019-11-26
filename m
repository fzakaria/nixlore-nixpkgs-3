From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/73] misc: cleanup old file
Date: Tue, 26 Nov 2019 03:10:32 +0000
Message-ID: <74242.patch.d4742a1e93d9@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/d4742a1e93d94d3ea12b0c1133479e761c09fb06
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/nixos-cinnamon/default.nix | 12 ------------
 1 file changed, 12 deletions(-)
 delete mode 100644 pkgs/desktops/nixos-cinnamon/default.nix

diff --git a/pkgs/desktops/nixos-cinnamon/default.nix b/pkgs/desktops/nixos-cinnamon/default.nix
deleted file mode 100644
index 39efa9fa95d9..000000000000
--- a/pkgs/desktops/nixos-cinnamon/default.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-self: super:
-
-{
-  cinnamon = super.callPackage ./cinnamon { };
-  cinnamon-desktop = super.callPackage ./cinnamon-desktop { };
-  cinnamon-menus = super.callPackage ./cinnamon-menus { };
-  cinnamon-session = super.callPackage ./cinnamon-session { gconf = super.gnome2.GConf; };
-  cinnamon-settings-daemon = super.callPackage ./cinnamon-settings-daemon { };
-  cjs = super.callPackage ./cjs { };
-  muffin = super.callPackage ./muffin { };
-  xapps = super.callPackage ./xapps { };
-}
