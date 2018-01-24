From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terminator: wrapGAppsHook is a native build input
Date: Wed, 24 Jan 2018 08:54:08 +0000
Message-ID: <34218.patch.98132a88916c@nixpkgs.nixlore.dev>
In-Reply-To: <34218@nixpkgs.nixlore.dev>
References: <34218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34218/commits/98132a88916c6279efae2670b1268de200026807
X-GitHub-Login: rinaldus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/terminator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/terminator/default.nix b/pkgs/applications/misc/terminator/default.nix
index 0bab1def6e43..59ea70e3da2d 100644
--- a/pkgs/applications/misc/terminator/default.nix
+++ b/pkgs/applications/misc/terminator/default.nix
@@ -11,8 +11,8 @@ pythonPackages.buildPythonApplication rec {
     sha256 = "95f76e3c0253956d19ceab2f8da709a496f1b9cf9b1c5b8d3cd0b6da3cc7be69";
   };
 
-  nativeBuildInputs = [ file intltool ];
-  buildInputs = [ gtk3 gnome3.vte gobjectIntrospection wrapGAppsHook cairo ];
+  nativeBuildInputs = [ file intltool wrapGAppsHook ];
+  buildInputs = [ gtk3 gnome3.vte gobjectIntrospection cairo ];
 
   pythonPath = with pythonPackages; [
     pygobject3 vte keybinder notify gettext psutil
