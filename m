From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] sane-backends: add Darwin compatibility
Date: Fri, 25 Jan 2019 12:42:50 +0000
Message-ID: <54573.patch.6d11953c59a4@nixpkgs.nixlore.dev>
In-Reply-To: <54573@nixpkgs.nixlore.dev>
References: <54573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54573/commits/6d11953c59a4d55e18148cfdb9eb20b08bbe9942
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have only tested building, not running.
---
 pkgs/applications/graphics/sane/backends/generic.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/sane/backends/generic.nix b/pkgs/applications/graphics/sane/backends/generic.nix
index 0f47c82f0325..7f7a97d97f8a 100644
--- a/pkgs/applications/graphics/sane/backends/generic.nix
+++ b/pkgs/applications/graphics/sane/backends/generic.nix
@@ -24,7 +24,8 @@ stdenv.mkDerivation {
     ++ stdenv.lib.optional (libusb1 != null) "--enable-libusb_1_0"
     ;
 
-  buildInputs = [ avahi libusb1 libv4l net_snmp libpng ];
+  buildInputs = [ avahi libusb1 net_snmp libpng ]
+    ++ stdenv.lib.optional (!stdenv.isDarwin) libv4l;
   nativeBuildInputs = [ gettext pkgconfig ];
   enableParallelBuilding = true;
 
@@ -72,6 +73,6 @@ stdenv.mkDerivation {
     license = licenses.gpl2Plus;
 
     maintainers = with maintainers; [ peti ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
