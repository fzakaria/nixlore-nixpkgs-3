From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wmfocus: fix buildInputs
Date: Tue, 02 Oct 2018 14:07:11 +0000
Message-ID: <47662.patch.2255419e9c0d@nixpkgs.nixlore.dev>
In-Reply-To: <47662@nixpkgs.nixlore.dev>
References: <47662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47662/commits/2255419e9c0d38be372db77d45a845b8b6a71399
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/wmfocus.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/i3/wmfocus.nix b/pkgs/applications/window-managers/i3/wmfocus.nix
index 169b1febb0d0..546589623cbd 100644
--- a/pkgs/applications/window-managers/i3/wmfocus.nix
+++ b/pkgs/applications/window-managers/i3/wmfocus.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, rustPlatform,
-  xorg, python3, pkgconfig, glib, cmake, cairo, libxkbcommon }:
+  xorg, python3, pkgconfig, cairo, libxkbcommon }:
 let
   pname = "wmfocus";
   version = "1.0.2";
@@ -8,8 +8,8 @@ rustPlatform.buildRustPackage {
   inherit pname version;
   name = "${pname}-${version}";
 
-  buildInputs = [python3 pkgconfig glib xorg.libX11 cmake cairo xorg.libX11];
-  nativeBuildInputs = [libxkbcommon xorg.libxcb xorg.xcbutilkeysyms];
+  nativeBuildInputs = [ python3 pkgconfig ];
+  buildInputs = [ cairo libxkbcommon xorg.xcbutilkeysyms ];
 
   # For now, this is the only available featureset. This is also why the file is
   # in the i3 folder, even though it might be useful for more than just i3
