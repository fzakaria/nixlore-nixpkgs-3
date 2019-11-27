From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alacritty: use hiPrio (fix #71300)
Date: Wed, 27 Nov 2019 19:28:49 +0000
Message-ID: <74358.patch.274e34e478db@nixpkgs.nixlore.dev>
In-Reply-To: <74358@nixpkgs.nixlore.dev>
References: <74358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74358/commits/274e34e478dba68ea21a36c8400e6d65d40763df
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should allow `alacritty` to override any `terminfo/a/alacritty*` files
provided by `ncurses` with the ones freshly compiled with `tic`.
---
 pkgs/top-level/all-packages.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0f49075972e0..a57ff8add671 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -571,10 +571,14 @@ in
 
   albert = libsForQt5.callPackage ../applications/misc/albert {};
 
-  alacritty = callPackage ../applications/misc/alacritty {
+  /* Give alacritty a higher priority to override any `terminfo/a/alacritty*`
+     files provided by `ncurses` with the ones freshly compiled with `tic`.
+     Relevant issue: https://github.com/NixOS/nixpkgs/issues/71300
+  */
+  alacritty = hiPrio (callPackage ../applications/misc/alacritty {
     inherit (xorg) libXcursor libXxf86vm libXi;
     inherit (darwin.apple_sdk.frameworks) AppKit CoreGraphics CoreServices CoreText Foundation OpenGL;
-  };
+  });
 
   aldo = callPackage ../applications/radio/aldo { };
 
@@ -6643,7 +6647,7 @@ in
   thin-provisioning-tools = callPackage ../tools/misc/thin-provisioning-tools {  };
 
   tiled = libsForQt5.callPackage ../applications/editors/tiled { };
-  
+
   tiledb = callPackage ../development/libraries/tiledb { };
 
   timemachine = callPackage ../applications/audio/timemachine { };
