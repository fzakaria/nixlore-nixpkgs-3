From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] spice-vdagent: 0.16.0 -> 0.17.0
Date: Sat, 24 Sep 2016 11:46:57 +0000
Message-ID: <18921.patch.0d20194889c3@nixpkgs.nixlore.dev>
In-Reply-To: <18921@nixpkgs.nixlore.dev>
References: <18921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18921/commits/0d20194889c3b9d4bf536cca6bd2d5f8d2e8e4e6
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/spice-vdagent/default.nix             | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/virtualization/spice-vdagent/default.nix b/pkgs/applications/virtualization/spice-vdagent/default.nix
index add5f96e7f59..7a43a8b88009 100644
--- a/pkgs/applications/virtualization/spice-vdagent/default.nix
+++ b/pkgs/applications/virtualization/spice-vdagent/default.nix
@@ -1,16 +1,17 @@
 {stdenv, fetchurl, pkgconfig, alsaLib, spice_protocol, glib,
- libpciaccess, libxcb, libXrandr, libXinerama, libXfixes}:
+ libpciaccess, libxcb, libXrandr, libXinerama, libXfixes, dbus}:
 stdenv.mkDerivation rec {
-  name = "spice-vdagent-0.16.0";
+  name = "spice-vdagent-0.17.0";
   src = fetchurl {
     url = "http://www.spice-space.org/download/releases/${name}.tar.bz2";
-    sha256 = "0z8gwc5va2i64mjippavmxajdb9az83ffqyhlbynm6dxw131d5av";
+    sha256 = "0gdkyylyg1hksg0i0anvznqfli2q39335fnrmcd6847frpc8njpi";
   };
   postPatch = ''
     substituteInPlace data/spice-vdagent.desktop --replace /usr $out
   '';
   buildInputs = [ pkgconfig alsaLib spice_protocol glib
-                  libpciaccess libxcb libXrandr libXinerama libXfixes ] ;
+                  libpciaccess libxcb libXrandr libXinerama libXfixes
+                  dbus ] ;
   meta = {
     description = "Enhanced SPICE integration for linux QEMU guest";
     longDescription = ''
