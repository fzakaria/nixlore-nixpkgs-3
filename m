From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/39] gdm: does not understand with-systemd
Date: Thu, 29 Sep 2016 14:53:16 +0000
Message-ID: <19081.patch.878d5ea1526c@nixpkgs.nixlore.dev>
In-Reply-To: <19081@nixpkgs.nixlore.dev>
References: <19081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19081/commits/878d5ea1526c2f7cae0a0d8713e4ac7759477329
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/3.22/core/gdm/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/3.22/core/gdm/default.nix b/pkgs/desktops/gnome-3/3.22/core/gdm/default.nix
index 34f8a4bc1cca..9a11ca82bba6 100644
--- a/pkgs/desktops/gnome-3/3.22/core/gdm/default.nix
+++ b/pkgs/desktops/gnome-3/3.22/core/gdm/default.nix
@@ -12,7 +12,6 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--sysconfdir=/etc"
                      "--localstatedir=/var"
-                     "--with-systemd=yes"
                      "--with-plymouth=yes"
                      "--with-systemdsystemunitdir=$(out)/etc/systemd/system" ];
 
