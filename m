From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] gnome2.gnome_icon_theme: minor layout change
Date: Sat, 04 Apr 2020 02:30:28 +0000
Message-ID: <84230.patch.2e7067f98485@nixpkgs.nixlore.dev>
In-Reply-To: <84230@nixpkgs.nixlore.dev>
References: <84230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84230/commits/2e7067f984851475a2787d8c5eeaecfd318e5e37
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome-2/desktop/gnome-icon-theme/default.nix    | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome-2/desktop/gnome-icon-theme/default.nix b/pkgs/desktops/gnome-2/desktop/gnome-icon-theme/default.nix
index 4fbaa0e09680..0ced95cb96b5 100644
--- a/pkgs/desktops/gnome-2/desktop/gnome-icon-theme/default.nix
+++ b/pkgs/desktops/gnome-2/desktop/gnome-icon-theme/default.nix
@@ -9,10 +9,17 @@ stdenv.mkDerivation rec {
     sha256 = "0fjh9qmmgj34zlgxb09231ld7khys562qxbpsjlaplq2j85p57im";
   };
 
-  nativeBuildInputs = [ pkgconfig intltool iconnamingutils gtk2 ];
+  nativeBuildInputs = [
+    pkgconfig
+    intltool
+    iconnamingutils
+    gtk2
+  ];
 
-  # remove a tree of dirs with no files within
-  postInstall = '' rm -r "$out/share/locale" '';
+  postInstall = ''
+    # remove a tree of dirs with no files within
+    rm -r "$out/share/locale"
+  '';
 
   meta = with stdenv.lib; {
     description = "Collection of icons for the GNOME 2 desktop";
