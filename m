From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] gnome2.gnome_icon_theme: do not drop icon theme cache
Date: Sat, 04 Apr 2020 02:30:29 +0000
Message-ID: <84230.patch.a396bc1a9b2c@nixpkgs.nixlore.dev>
In-Reply-To: <84230@nixpkgs.nixlore.dev>
References: <84230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84230/commits/a396bc1a9b2c628babf0536547b4c21d918a43c1
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-2/desktop/gnome-icon-theme/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/gnome-2/desktop/gnome-icon-theme/default.nix b/pkgs/desktops/gnome-2/desktop/gnome-icon-theme/default.nix
index 0ced95cb96b5..30dacbae740d 100644
--- a/pkgs/desktops/gnome-2/desktop/gnome-icon-theme/default.nix
+++ b/pkgs/desktops/gnome-2/desktop/gnome-icon-theme/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
     gtk2
   ];
 
+  dontDropIconThemeCache = true;
+
   postInstall = ''
     # remove a tree of dirs with no files within
     rm -r "$out/share/locale"
