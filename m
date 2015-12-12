From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geoclue2: 2.1.10 -> 2.4.1
Date: Sat, 12 Dec 2015 13:29:07 +0000
Message-ID: <11652.patch.cc79a6360bdf@nixpkgs.nixlore.dev>
In-Reply-To: <11652@nixpkgs.nixlore.dev>
References: <11652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11652/commits/cc79a6360bdfb57b610df21c84f918c4262bafd7
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/geoclue/2.0.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/geoclue/2.0.nix b/pkgs/development/libraries/geoclue/2.0.nix
index 88545bf732c2..73d3bb92e7ec 100644
--- a/pkgs/development/libraries/geoclue/2.0.nix
+++ b/pkgs/development/libraries/geoclue/2.0.nix
@@ -1,18 +1,18 @@
 { fetchurl, stdenv, intltool, pkgconfig, glib, json_glib, libsoup, geoip
-, dbus, dbus_glib, networkmanager, modemmanager
+, dbus, dbus_glib, modemmanager, avahi
 }:
 
 stdenv.mkDerivation rec {
-  name = "geoclue-2.1.10";
+  name = "geoclue-2.4.1";
 
   src = fetchurl {
-    url = "http://www.freedesktop.org/software/geoclue/releases/2.1/${name}.tar.xz";
-    sha256 = "0s0ws2bx5g1cbjamxmm448r4n4crha2fwpzm8zbx6cq6qslygmzi";
+    url = "http://www.freedesktop.org/software/geoclue/releases/2.4/${name}.tar.xz";
+    sha256 = "1m1l1npdv804m98xhfpd1wl1whrrp2pjivliwwlnyk86yq0gs6cs";
   };
 
   buildInputs =
    [ intltool pkgconfig glib json_glib libsoup geoip
-     dbus dbus_glib networkmanager modemmanager
+     dbus dbus_glib modemmanager avahi
    ];
 
   preConfigure = ''
