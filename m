From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make mpv mpris install script not in $out
Date: Wed, 17 Jul 2019 07:25:46 +0000
Message-ID: <64976.patch.743559dd703b@nixpkgs.nixlore.dev>
In-Reply-To: <64976@nixpkgs.nixlore.dev>
References: <64976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64976/commits/743559dd703b1b8b85c4973368cb384e828e739f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved mpris.so to $out/etc/mpv/scripts/. Copying mpris.so to just $out
doesn't really help users who wish to use this plugin, now, users can
install this package to their environment and link:
~/.nix-profile/etc/mpv/scripts/mpris.so to ~/.config/mpv/scripts/.
---
 pkgs/applications/video/mpv/scripts/mpris.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/scripts/mpris.nix b/pkgs/applications/video/mpv/scripts/mpris.nix
index 778dc52d96a1..ed539f3411c2 100644
--- a/pkgs/applications/video/mpv/scripts/mpris.nix
+++ b/pkgs/applications/video/mpv/scripts/mpris.nix
@@ -16,7 +16,8 @@ stdenv.mkDerivation rec {
   buildInputs = [ gobject-introspection mpv ];
 
   installPhase = ''
-    cp mpris.so $out
+    mkdir -p $out/etc/mpv/scripts
+    cp mpris.so $out/etc/mpv/scripts
   '';
 
   meta = with stdenv.lib; {
