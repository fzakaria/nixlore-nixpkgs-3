From: "Pierre Chevalier" <pierrechevalier83@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gdm: start gdm on tty7 rather than default tty1
Date: Sun, 19 Nov 2017 11:00:27 +0000
Message-ID: <31820.patch.dbea806f27d1@nixpkgs.nixlore.dev>
In-Reply-To: <31820@nixpkgs.nixlore.dev>
References: <31820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31820/commits/dbea806f27d16417b0fa9e46a972f2b130335cd3
X-GitHub-Login: pierrechevalier83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixes nixos-rebuild switch/test issue with GNOME
  https://github.com/NixOS/nixpkgs/issues/21439
- The solution was given here:
  https://github.com/deedrah/nixpkgs/commit/d761e66a41e09bb0a1ebe31612f3678f9ba801a1#commitcomment-25382880
---
 pkgs/desktops/gnome-3/core/gdm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/gnome-3/core/gdm/default.nix b/pkgs/desktops/gnome-3/core/gdm/default.nix
index 09e27e7c0c5f..ee7d9975b760 100644
--- a/pkgs/desktops/gnome-3/core/gdm/default.nix
+++ b/pkgs/desktops/gnome-3/core/gdm/default.nix
@@ -14,6 +14,7 @@ stdenv.mkDerivation rec {
   configureFlags = [ "--sysconfdir=/etc"
                      "--localstatedir=/var"
                      "--with-plymouth=yes"
+                     "--with-initial-vt=7"
                      "--with-systemdsystemunitdir=$(out)/etc/systemd/system" ];
 
   nativeBuildInputs = [ autoreconfHook pkgconfig ];
