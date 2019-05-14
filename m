From: =?utf-8?q?Tor_Hedin_Br=C3=B8nner?= <torhedinbronner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome3.gnome-desktop: 3.32.1 -> 3.32.2
Date: Tue, 14 May 2019 14:42:04 +0000
Message-ID: <61497.patch.ab6f0abf95cd@nixpkgs.nixlore.dev>
In-Reply-To: <61497@nixpkgs.nixlore.dev>
References: <61497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61497/commits/ab6f0abf95cd48f1edf3c1f26e2887a087f5f7df
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix thumbnailer sandbox escape, CVE-2019-11460

closes #60837
---
 pkgs/desktops/gnome-3/core/gnome-desktop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome-3/core/gnome-desktop/default.nix b/pkgs/desktops/gnome-3/core/gnome-desktop/default.nix
index 6f49afe82bf2..4a614b880728 100644
--- a/pkgs/desktops/gnome-3/core/gnome-desktop/default.nix
+++ b/pkgs/desktops/gnome-3/core/gnome-desktop/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   name = "gnome-desktop-${version}";
-  version = "3.32.1";
+  version = "3.32.2";
 
   outputs = [ "out" "dev" "devdoc" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-desktop/${stdenv.lib.versions.majorMinor version}/${name}.tar.xz";
-    sha256 = "040s8ia26xyq25zcd9xji9f5jhsddqd7a23jassy429bir34sxkg";
+    sha256 = "0bidx4626x7k2myv6f64qv4fzmxv8v475wibiz19kj8hjfr737q9";
   };
 
   enableParallelBuilding = true;
