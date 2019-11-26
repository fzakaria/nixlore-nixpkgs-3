From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/73] fix: cinnamon
Date: Tue, 26 Nov 2019 03:11:26 +0000
Message-ID: <74242.patch.6e5a6b7df02b@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/6e5a6b7df02bfae0e9876732bb55f49977fce788
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/cinnamon-common/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
index 1113e97f3304..b777383bc7a2 100644
--- a/pkgs/desktops/cinnamon/cinnamon-common/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
@@ -24,6 +24,7 @@
   wrapGAppsHook,
   libxml2,
   gnome2,
+  gnome3,
   python3,
   keybinder3,
   cairo }:
@@ -61,6 +62,7 @@ stdenv.mkDerivation rec {
     polkit
     libxml2
     keybinder3
+    gnome3.caribou
   ];
 
   nativeBuildInputs = [
