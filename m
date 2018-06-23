From: "Michishige Kaito" <me@mkaito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove unnecessary reference to python27Packages
Date: Sat, 23 Jun 2018 23:33:17 +0000
Message-ID: <42467.patch.3b6970542a03@nixpkgs.nixlore.dev>
In-Reply-To: <42467@nixpkgs.nixlore.dev>
References: <42467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42467/commits/3b6970542a0321db0a9752aa22c41b02fe78a9b0
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 08bf0463955a..1bc1dd21a9d8 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -2,7 +2,7 @@
 , pkgconfig, intltool, autoreconfHook, substituteAll
 , file, expat, libdrm, xorg, wayland, wayland-protocols, openssl
 , llvmPackages, libffi, libomxil-bellagio, libva-minimal
-, libelf, libvdpau, valgrind-light, python2, python27Packages
+, libelf, libvdpau, valgrind-light, python2
 , libglvnd
 , grsecEnabled ? false
 , enableRadv ? true
@@ -154,7 +154,7 @@ let self = stdenv.mkDerivation {
     libX11 libXext libxcb libXt libXfixes libxshmfence
     libffi wayland wayland-protocols libvdpau libelf libXvMC
     libomxil-bellagio libva-minimal libpthreadstubs openssl/*or another sha1 provider*/
-    valgrind-light python2 python27Packages.Mako
+    valgrind-light python2 python2.pkgs.Mako
   ];
 
   enableParallelBuilding = true;
