From: "wmertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde-workspace: Use automatic version
Date: Sun, 05 Oct 2014 09:07:26 +0000
Message-ID: <4383.patch.ef5d8498e7a6@nixpkgs.nixlore.dev>
In-Reply-To: <4383@nixpkgs.nixlore.dev>
References: <4383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4383/commits/ef5d8498e7a667a1c562b17630e6d6f9c4ee3aed
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/4265#discussion_r18430068

This should work but I didn't test it :grin:
---
 pkgs/desktops/kde-4.14/kde-workspace.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/desktops/kde-4.14/kde-workspace.nix b/pkgs/desktops/kde-4.14/kde-workspace.nix
index 537beaac6ae6..4231a1d7c0b9 100644
--- a/pkgs/desktops/kde-4.14/kde-workspace.nix
+++ b/pkgs/desktops/kde-4.14/kde-workspace.nix
@@ -5,14 +5,6 @@
 }:
 
 kde {
-
-  version = "4.11.6";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/4.12.2/src/kde-workspace-4.11.6.tar.xz";
-    sha256 = "0lk3k9zl4x4il5dqpw7mf25gv8a3y48fd3jq3jvgmwwlviwcpcz1";
-  };
-
 #todo: wayland, xmms,   libusb isn't found
   buildInputs =
     [ kdelibs qimageblitz libdbusmenu_qt xorg.libxcb xorg.xcbutilimage libjpeg
