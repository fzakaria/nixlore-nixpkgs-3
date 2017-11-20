From: "Pierre Chevalier" <pierrechevalier83@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gdm: start gdm on tty7 rather than default tty1
Date: Mon, 20 Nov 2017 21:50:54 +0000
Message-ID: <31873.patch.53a7e047cfd4@nixpkgs.nixlore.dev>
In-Reply-To: <31873@nixpkgs.nixlore.dev>
References: <31873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31873/commits/53a7e047cfd4215c39ea48bd4ab4c0b0cc8c5399
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixes nixos-rebuild switch/test issue with GNOME
  https://github.com/NixOS/nixpkgs/issues/21439
- The solution was given here:
  https://github.com/deedrah/nixpkgs/commit/d761e66a41e09bb0a1ebe31612f3678f9ba801a1#commitcomment-25382880

(cherry picked from commit 37875c4a779def00b4374282543438f1532d10db)
---
 pkgs/desktops/gnome-3/core/gdm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/gnome-3/core/gdm/default.nix b/pkgs/desktops/gnome-3/core/gdm/default.nix
index 59f0381f2e87..7f9daf974599 100644
--- a/pkgs/desktops/gnome-3/core/gdm/default.nix
+++ b/pkgs/desktops/gnome-3/core/gdm/default.nix
@@ -14,6 +14,7 @@ stdenv.mkDerivation rec {
   configureFlags = [ "--sysconfdir=/etc"
                      "--localstatedir=/var"
                      "--with-plymouth=yes"
+                     "--with-initial-vt=7"
                      "--with-systemdsystemunitdir=$(out)/etc/systemd/system" ];
 
   buildInputs = [ pkgconfig glib itstool libxml2 intltool autoreconfHook
