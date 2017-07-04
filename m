From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions.topicons-plus: glib is a buildInput
Date: Tue, 04 Jul 2017 11:53:30 +0000
Message-ID: <27116.patch.226ed5108c9b@nixpkgs.nixlore.dev>
In-Reply-To: <27116@nixpkgs.nixlore.dev>
References: <27116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27116/commits/226ed5108c9bd66c301dc499dac4134bdc56ca3e
X-GitHub-Login: emanueleperuffo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/extensions/topicons-plus/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome-3/extensions/topicons-plus/default.nix b/pkgs/desktops/gnome-3/extensions/topicons-plus/default.nix
index ff26ff532abd..4612c35ad250 100644
--- a/pkgs/desktops/gnome-3/extensions/topicons-plus/default.nix
+++ b/pkgs/desktops/gnome-3/extensions/topicons-plus/default.nix
@@ -11,9 +11,9 @@ stdenv.mkDerivation rec {
     sha256 = "0pwpg72ihgj2jl9pg63y0hibdsl27srr3mab881w0gh17vwyixzi";
   };
 
-  nativeBuildInputs = [
-    glib gettext
-  ];
+  buildInputs = [ glib ];
+
+  nativeBuildInputs = [ gettext ];
 
   makeFlags = [ "INSTALL_PATH=$(out)/share/gnome-shell/extensions" ];
 
