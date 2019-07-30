From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal: disable tests
Date: Tue, 30 Jul 2019 19:50:38 +0000
Message-ID: <65612.patch.ee304799076e@nixpkgs.nixlore.dev>
In-Reply-To: <65612@nixpkgs.nixlore.dev>
References: <65612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65612/commits/ee304799076e01b40c1db37e98a005a066f75419
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have installed one's anyway.
---
 pkgs/development/libraries/xdg-desktop-portal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
index 3f02946c7704..7946f481fb33 100644
--- a/pkgs/development/libraries/xdg-desktop-portal/default.nix
+++ b/pkgs/development/libraries/xdg-desktop-portal/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook pkgconfig libxml2 wrapGAppsHook ];
   buildInputs = [ glib pipewire fontconfig flatpak acl dbus geoclue2 fuse gsettings-desktop-schemas ];
 
-  doCheck = true; # XXX: investigate!
+  doCheck = false; # impure!
 
   configureFlags = [
     "--enable-installed-tests"
