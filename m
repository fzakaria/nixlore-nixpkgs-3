From: "Eduard Carreras" <ecarreras@gisce.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix waf env python to ${python}/bin/python
Date: Tue, 23 Oct 2012 17:44:57 +0000
Message-ID: <170.patch.4be6b18fdf2f@nixpkgs.nixlore.dev>
In-Reply-To: <170@nixpkgs.nixlore.dev>
References: <170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170/commits/4be6b18fdf2f664427b7f442b5a21bf48ec8034e
X-GitHub-Login: ecarreras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce-4.8/applications/gigolo.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/xfce-4.8/applications/gigolo.nix b/pkgs/desktops/xfce-4.8/applications/gigolo.nix
index 1353546bcc1b..5215697bbca9 100644
--- a/pkgs/desktops/xfce-4.8/applications/gigolo.nix
+++ b/pkgs/desktops/xfce-4.8/applications/gigolo.nix
@@ -10,6 +10,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ python gettext intltool gtk pkgconfig gvfs];
 
+  preConfigure = ''
+    sed -i "waf" -e "1 s^.*/env[ ]*python^#!${python}/bin/python^";
+  '';
+
   meta = {
     homepage = http://goodies.xfce.org/projects/applications/gigolo;
     description = "Gigolo is a frontend to easily manage connections to remote filesystems";
