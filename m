From: "Vladyslav Mykhailichenko" <dywedir@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arc-theme: fix `config.allowAliases = false` evaluation
Date: Thu, 27 Sep 2018 16:01:58 +0000
Message-ID: <47427.patch.986cc850d9c8@nixpkgs.nixlore.dev>
In-Reply-To: <47427@nixpkgs.nixlore.dev>
References: <47427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47427/commits/986cc850d9c8f8c9600b81a5255d9b60e3e6837f
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/themes/arc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/themes/arc/default.nix b/pkgs/misc/themes/arc/default.nix
index d9846415484b..0fc86e096f3d 100644
--- a/pkgs/misc/themes/arc/default.nix
+++ b/pkgs/misc/themes/arc/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, sassc, autoreconfHook, pkgconfig, gtk3
-, gnome-themes-standard, gtk-engine-murrine, optipng, inkscape}:
+, gnome-themes-extra, gtk-engine-murrine, optipng, inkscape}:
 
 let
   pname = "arc-theme";
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook pkgconfig sassc optipng inkscape ];
   buildInputs = [ gtk3 ];
 
-  propagatedUserEnvPkgs = [ gnome-themes-standard gtk-engine-murrine ];
+  propagatedUserEnvPkgs = [ gnome-themes-extra gtk-engine-murrine ];
 
   postPatch = ''
     find . -name render-assets.sh |
