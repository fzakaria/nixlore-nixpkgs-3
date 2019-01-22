From: "Alex Branham" <alex.branham@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redshift: Install systemd user unit files
Date: Tue, 22 Jan 2019 20:31:11 +0000
Message-ID: <54480.patch.4297e589d28f@nixpkgs.nixlore.dev>
In-Reply-To: <54480@nixpkgs.nixlore.dev>
References: <54480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54480/commits/4297e589d28f0ff5d76f5cc575ac51805de8fd1b
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/redshift/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
index d8512754f6a7..cc6b7006cf89 100644
--- a/pkgs/applications/misc/redshift/default.nix
+++ b/pkgs/applications/misc/redshift/default.nix
@@ -9,6 +9,7 @@
 , withGeolocation ? true
 , withCoreLocation ? withGeolocation && stdenv.isDarwin, CoreLocation, Foundation, Cocoa
 , withGeoclue ? withGeolocation && stdenv.isLinux, geoclue
+, useSystemd ? true
 }:
 
 stdenv.mkDerivation rec {
@@ -44,7 +45,7 @@ stdenv.mkDerivation rec {
     "--enable-drm=${if withDrm then "yes" else "no"}"
     "--enable-quartz=${if withQuartz then "yes" else "no"}"
     "--enable-corelocation=${if withCoreLocation then "yes" else "no"}"
-  ];
+  ] ++ stdenv.lib.optional (stdenv.isLinux && useSystemd) "--with-systemduserunitdir=\${out}/lib/systemd/user";
 
   buildInputs = [
     gobject-introspection
