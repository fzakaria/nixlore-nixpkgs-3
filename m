From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sublime3: fix icon
Date: Sat, 09 Mar 2019 17:15:06 +0000
Message-ID: <57130.patch.8278eec80858@nixpkgs.nixlore.dev>
In-Reply-To: <57130@nixpkgs.nixlore.dev>
References: <57130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57130/commits/8278eec808583f98134c90f2512345a7b3f37192
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNOME Shell no longer showed icon of Sublime Text for me,
nixos-rebuild switch with this followed by touching ~/.local/share/icons
fixed it.
---
 pkgs/applications/editors/sublime/3/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/sublime/3/common.nix b/pkgs/applications/editors/sublime/3/common.nix
index 937764f0ab8b..dfd5644f9758 100644
--- a/pkgs/applications/editors/sublime/3/common.nix
+++ b/pkgs/applications/editors/sublime/3/common.nix
@@ -122,9 +122,9 @@ in stdenv.mkDerivation (rec {
 
     ln $out/bin/subl $out/bin/sublime
     ln $out/bin/subl $out/bin/sublime3
-    mkdir -p $out/share/applications
+    mkdir -p $out/share/applications $out/share/icons/hicolor/256x256
     ln -s $sublime/sublime_text.desktop $out/share/applications/sublime_text.desktop
-    ln -s $sublime/Icon/256x256/ $out/share/icons
+    ln -s $sublime/Icon/256x256/ $out/share/icons/hicolor/256x256/apps
   '';
 
   meta = with stdenv.lib; {
