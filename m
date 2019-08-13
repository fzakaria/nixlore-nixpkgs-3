From: "Alexei Robyn" <shados@shados.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quassel: use wrapQtAppsHook for the client
Date: Tue, 13 Aug 2019 04:28:39 +0000
Message-ID: <66550.patch.bad98082abeb@nixpkgs.nixlore.dev>
In-Reply-To: <66550@nixpkgs.nixlore.dev>
References: <66550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66550/commits/bad98082abebcfc542a666efdd270793736a0a7a
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/irc/quassel/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/irc/quassel/default.nix b/pkgs/applications/networking/irc/quassel/default.nix
index 6aacdde544bc..59fcdb78f064 100644
--- a/pkgs/applications/networking/irc/quassel/default.nix
+++ b/pkgs/applications/networking/irc/quassel/default.nix
@@ -4,7 +4,7 @@
 , tag ? "-kf5" # tag added to the package name
 , static ? false # link statically
 
-, stdenv, fetchFromGitHub, cmake, makeWrapper, dconf
+, stdenv, fetchFromGitHub, cmake, makeWrapper, dconf, wrapQtAppsHook
 , qtbase, qtscript
 , phonon, libdbusmenu, qca-qt5
 
@@ -56,6 +56,7 @@ in with stdenv; mkDerivation rec {
       knotifications knotifyconfig ktextwidgets kwidgetsaddons
       kxmlgui
     ];
+  nativeBuildInputs = lib.optional buildClient [ wrapQtAppsHook ];
 
   cmakeFlags = [
     "-DEMBED_DATA=OFF"
