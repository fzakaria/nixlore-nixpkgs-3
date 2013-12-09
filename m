From: "Roelof Wobben" <rwobben@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] changed gnome-desktop
Date: Mon, 09 Dec 2013 10:35:24 +0000
Message-ID: <1346.patch.111ad64154eb@nixpkgs.nixlore.dev>
In-Reply-To: <1346@nixpkgs.nixlore.dev>
References: <1346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1346/commits/111ad64154eb50424cda6d02e81bf5df3dc96143
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/cinnamon-desktop.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/cinnamon/cinnamon-desktop.nix b/pkgs/desktops/cinnamon/cinnamon-desktop.nix
index d3cf04e835d1..dbc3489bca7c 100644
--- a/pkgs/desktops/cinnamon/cinnamon-desktop.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-desktop.nix
@@ -22,6 +22,10 @@ stdenv.mkDerivation {
     xkeyboard_config libxkbfile libX11 libXrandr libXext
   ];
 
+  postInstall  = ''
+     ${glib}/bin/glib-compile-schemas $out/share/glib-2.0/schemas/
+   '';
+
   meta = {
     homepage = "http://cinnamon.linuxmint.com";
     description = "Library and data for various Cinnamon modules";
