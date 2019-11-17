From: "Chris Rendle-Short" <chris@killred.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zim: fix missing app name and icon on Wayland
Date: Sun, 17 Nov 2019 01:26:59 +0000
Message-ID: <73528.patch.0b895ddc62ac@nixpkgs.nixlore.dev>
In-Reply-To: <73528@nixpkgs.nixlore.dev>
References: <73528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73528/commits/0b895ddc62acd2f05c8539393ee5822e2e7a8788
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since zim is wrapped the appid changes to `.zim-wrapped`. Renaming the
desktop file to match means that the app icon is displayed properly on
Wayland.

Tested on Gnome/Wayland.
---
 pkgs/applications/office/zim/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/office/zim/default.nix b/pkgs/applications/office/zim/default.nix
index 5afc03a3bd6d..dd60516bd826 100644
--- a/pkgs/applications/office/zim/default.nix
+++ b/pkgs/applications/office/zim/default.nix
@@ -31,6 +31,9 @@ python3Packages.buildPythonApplication rec {
     python test.py
   '';
 
+  postInstall = ''
+    mv $out/share/applications/{zim,.zim-wrapped}.desktop
+  '';
 
   meta = with stdenv.lib; {
     description = "A desktop wiki";
