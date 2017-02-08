From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] chromium.mkDerivation: use ninja from nativeBuildInputs
Date: Wed, 08 Feb 2017 19:57:55 +0000
Message-ID: <22568.patch.781022de46fd@nixpkgs.nixlore.dev>
In-Reply-To: <22568@nixpkgs.nixlore.dev>
References: <22568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22568/commits/781022de46fd821ee0683d7e81de1a16f48e9b82
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also move Python packages there.
---
 pkgs/applications/networking/browsers/chromium/common.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index ea66703f166d..2acf5627756a 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -88,6 +88,11 @@ let
 
     nativeBuildInputs = [ gn which python2Packages.python perl pkgconfig ];
 
+    nativeBuildInputs = [
+      ninja which perl pkgconfig python
+      python2Packages.ply python2Packages.jinja2
+    ];
+
     buildInputs = defaultDependencies ++ [
       nspr nss systemd
       utillinux alsaLib
@@ -95,7 +100,6 @@ let
       glib gtk2 dbus_glib
       libXScrnSaver libXcursor libXtst mesa
       pciutils protobuf speechd libXdamage
-      python2Packages.ply python2Packages.jinja2
     ] ++ optional gnomeKeyringSupport libgnome_keyring3
       ++ optionals gnomeSupport [ gnome.GConf libgcrypt ]
       ++ optional enableSELinux libselinux
@@ -182,7 +186,7 @@ let
 
     buildPhase = let
       buildCommand = target: ''
-        "${ninja}/bin/ninja" -C "${buildPath}"  \
+        ninja -C "${buildPath}"  \
           -j$NIX_BUILD_CORES -l$NIX_BUILD_CORES \
           "${target}"
       '' + optionalString (target == "mksnapshot" || target == "chrome") ''
