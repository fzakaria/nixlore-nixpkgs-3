From: "Yurii Rashkovskii" <yrashk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] way-cooler: 0.5.2 -> 0.6.2
Date: Mon, 04 Dec 2017 02:27:15 +0000
Message-ID: <32298.patch.7966bfb71c9d@nixpkgs.nixlore.dev>
In-Reply-To: <32298@nixpkgs.nixlore.dev>
References: <32298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32298/commits/7966bfb71c9d91284aedfd8166d2fb821ba3ade3
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initially, running way-cooler result in a crash because it
couldn't find libwayland-server.so, this change also addresses
this by wrapping way-cooler to point it to wayland libraries.
---
 .../window-managers/way-cooler/default.nix     | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/window-managers/way-cooler/default.nix b/pkgs/applications/window-managers/way-cooler/default.nix
index 75c9e6ecf8c8..938680283800 100755
--- a/pkgs/applications/window-managers/way-cooler/default.nix
+++ b/pkgs/applications/window-managers/way-cooler/default.nix
@@ -1,27 +1,33 @@
 { stdenv, fetchFromGitHub, rustPlatform, pkgconfig
-, wayland, xwayland, wlc, dbus_libs, dbus_glib, cairo, libxkbcommon }:
+, wayland, xwayland, wlc, dbus_libs, dbus_glib, cairo, libxkbcommon
+, makeWrapper }:
 
 with rustPlatform;
 
 buildRustPackage rec {
   name = "way-cooler-${version}";
-  version = "0.5.2";
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "way-cooler";
     repo = "way-cooler";
     rev = "v${version}";
-    sha256 = "10s01x54kwjm2c85v57i6g3pvj5w3wpkjblj036mmd865fla1brb";
+    sha256 = "16zswn17c11piby899ciq386m7h7vjvr96f75l35qiswkmwb83kj";
   };
 
-  cargoSha256 = "06qivlybmmc49ksv4232sm1r4hp923xsq4c2ksa4i2azdzc1csdc";
+  cargoSha256 = "1b1mzjicgz1s0gvxq0d54l7r8jnyl0yzmv801n78yl4hwmmf7clv";
 
-  buildInputs = [ wlc dbus_libs dbus_glib cairo libxkbcommon ];
+  buildInputs = [ wlc dbus_libs dbus_glib cairo libxkbcommon wayland makeWrapper ];
 
   nativeBuildInputs = [ pkgconfig ];
 
+  postInstall = ''
+    mkdir -p $out/libexec
+    mv $out/bin/way-cooler $out/libexec
+    makeWrapper $out/libexec/way-cooler $out/bin/way-cooler --prefix LD_LIBRARY_PATH : ${wayland}/lib
+  '';
+
   meta = with stdenv.lib; {
-    broken = true;
     description = "Customizable Wayland compositor (window manager)";
     longDescription = ''
       Way Cooler is a customizable tiling window manager written in Rust
