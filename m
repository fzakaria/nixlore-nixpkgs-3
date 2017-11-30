From: "Milan Svoboda" <milan.svoboda@centrum.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kitty update 0.5.0
Date: Thu, 30 Nov 2017 08:28:10 +0000
Message-ID: <32193.patch.d00b75d2e83c@nixpkgs.nixlore.dev>
In-Reply-To: <32193@nixpkgs.nixlore.dev>
References: <32193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32193/commits/d00b75d2e83c802fc4744cc43f52f3baad9c78de
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kitty/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
index e1afac735d8e..6f0301f69fc8 100644
--- a/pkgs/applications/misc/kitty/default.nix
+++ b/pkgs/applications/misc/kitty/default.nix
@@ -1,8 +1,8 @@
-{ stdenv, fetchFromGitHub, pkgs, python3Packages, glfw, libunistring, glew, fontconfig, zlib, pkgconfig, ncurses, imagemagick, makeWrapper }:
+{ stdenv, fetchFromGitHub, pkgs, python3Packages, glfw, libunistring, harfbuzz, fontconfig, zlib, pkgconfig, ncurses, imagemagick, makeWrapper, xsel, libstartup_notification }:
 
 with python3Packages;
 buildPythonApplication rec {
-  version = "0.4.2";
+  version = "0.5.0";
   name = "kitty-${version}";
   format = "other";
 
@@ -10,10 +10,10 @@ buildPythonApplication rec {
     owner = "kovidgoyal";
     repo = "kitty";
     rev = "v${version}";
-    sha256 = "058676r2b83mjggbfc701v3vlviaslf7qciz8sm8lcda82k01wfp";
+    sha256 = "1w202rsgswagb3kiqbwg4xixcglip2hhz6wj1qx9x2whi4zl1l68";
   };
 
-  buildInputs = [ glew fontconfig glfw ncurses libunistring ];
+  buildInputs = [ fontconfig glfw ncurses libunistring harfbuzz ];
 
   nativeBuildInputs = [ pkgconfig ];
 
