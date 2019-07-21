From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk3: don't multiout demos
Date: Sun, 21 Jul 2019 19:11:16 +0000
Message-ID: <65237.patch.8438e3e67f05@nixpkgs.nixlore.dev>
In-Reply-To: <65237@nixpkgs.nixlore.dev>
References: <65237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65237/commits/8438e3e67f05f2600e2def07f5cc58ae214b6267
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk+/3.x.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/gtk+/3.x.nix b/pkgs/development/libraries/gtk+/3.x.nix
index 8c3df083087c..d814bb58fbc8 100644
--- a/pkgs/development/libraries/gtk+/3.x.nix
+++ b/pkgs/development/libraries/gtk+/3.x.nix
@@ -154,17 +154,13 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  # Make all demo related things in dev
-  postFixup =  ''
-    moveToOutput share/icons/hicolor "$dev"
-    moveToOutput share/applications "$dev"
-    moveToOutput share/gsettings-schemas "$dev"
-
+  # Wrap demos
+  postFixup =  optionalString (!stdenv.isDarwin) ''
     demos=(gtk3-demo gtk3-demo-application gtk3-icon-browser gtk3-widget-factory)
 
     for program in ''${demos[@]}; do
       wrapProgram $dev/bin/$program \
-        --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:$dev/share/gsettings-schemas/${pname}-${version}"
+        --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:$out/share/gsettings-schemas/${pname}-${version}"
     done
   '';
 
