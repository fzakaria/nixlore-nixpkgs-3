From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] popcorntime: added support for i686-linux
Date: Fri, 19 Jun 2015 21:43:41 +0000
Message-ID: <8423.patch.f2f0d98e53d6@nixpkgs.nixlore.dev>
In-Reply-To: <8423@nixpkgs.nixlore.dev>
References: <8423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8423/commits/f2f0d98e53d6960610b2d811a8a364e7fa235417
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/popcorntime/default.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/popcorntime/default.nix b/pkgs/applications/video/popcorntime/default.nix
index 80ec5051daea..8d294325a916 100644
--- a/pkgs/applications/video/popcorntime/default.nix
+++ b/pkgs/applications/video/popcorntime/default.nix
@@ -4,12 +4,21 @@
 let
   node-webkit = node_webkit_0_9;
   version = "0.3.7.2";
-  popcorntimePackage = stdenv.mkDerivation rec {
-    name = "popcorntime-package-${version}";
-    src = fetchurl {
+
+  srcs = {
+    x86_64-linux = fetchurl {
       url = "https://get.popcorntime.io/build/Popcorn-Time-${version}-Linux64.tar.xz";
-     sha256 = "0lm9k4fr73a9p00i3xj2ywa4wvjf9csadm0pcz8d6imwwq44sa8b";
+      sha256 = "0lm9k4fr73a9p00i3xj2ywa4wvjf9csadm0pcz8d6imwwq44sa8b";
+    };
+    i686-linux = fetchurl {
+      url = "https://get.popcorntime.io/build/Popcorn-Time-${version}-Linux32.tar.xz";
+      sha256 = "1dz1cp31qbwamm9pf8ydmzzhnb6d9z73bigdv3y74dgicz3dpr91";
     };
+  };
+
+  popcorntimePackage = stdenv.mkDerivation rec {
+    name = "popcorntime-package-${version}";
+    src = srcs."${stdenv.system}";
     sourceRoot = ".";
     installPhase = ''
       mkdir -p $out
