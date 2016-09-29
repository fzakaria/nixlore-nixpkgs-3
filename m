From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/39] gnome3_22.gnome-terminal: enable parallel build
Date: Thu, 29 Sep 2016 14:53:06 +0000
Message-ID: <19081.patch.7ad7efb7ee22@nixpkgs.nixlore.dev>
In-Reply-To: <19081@nixpkgs.nixlore.dev>
References: <19081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19081/commits/7ad7efb7ee22fbaaecb3973b57ee7d5eaef6a44a
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/3.22/core/gnome-terminal/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/gnome-3/3.22/core/gnome-terminal/default.nix b/pkgs/desktops/gnome-3/3.22/core/gnome-terminal/default.nix
index 6bf920b3e1c7..073a791ac3c8 100644
--- a/pkgs/desktops/gnome-3/3.22/core/gnome-terminal/default.nix
+++ b/pkgs/desktops/gnome-3/3.22/core/gnome-terminal/default.nix
@@ -21,6 +21,8 @@ stdenv.mkDerivation rec {
   # FIXME: enable for gnome3
   configureFlags = [ "--disable-migration" ];
 
+  enableParallelBuilding = true;
+
   meta = with stdenv.lib; {
     description = "The GNOME Terminal Emulator";
     homepage = https://wiki.gnome.org/Apps/Terminal/;
