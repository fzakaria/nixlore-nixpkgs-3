From: "Andrew Dunham" <andrew@du.nham.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xsecurelock: add "extraModules" option
Date: Mon, 24 Sep 2018 06:30:39 +0000
Message-ID: <47263.patch.6bcd904189b5@nixpkgs.nixlore.dev>
In-Reply-To: <47263@nixpkgs.nixlore.dev>
References: <47263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47263/commits/6bcd904189b5a5bd36faaab37006fb3d9e51da05
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xsecurelock/default.nix | 32 +++++++++++++++++++++++---
 1 file changed, 29 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/X11/xsecurelock/default.nix b/pkgs/tools/X11/xsecurelock/default.nix
index 4ee51100b339..afa5d71f7d9c 100644
--- a/pkgs/tools/X11/xsecurelock/default.nix
+++ b/pkgs/tools/X11/xsecurelock/default.nix
@@ -1,6 +1,25 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkgconfig
-, libX11, libXcomposite, libXft, libXmu, pam, apacheHttpd, imagemagick
-, pamtester, xscreensaver }:
+{ lib
+, stdenv
+, fetchFromGitHub
+
+, autoreconfHook
+, pkgconfig
+
+, libX11
+, libXcomposite
+, libXft
+, libXmu
+, pam
+, apacheHttpd
+, imagemagick
+, pamtester
+, xscreensaver
+
+# Extra modules to be copied into the derivation's helper directory;
+# xsecurelock will only run modules from this directory, so they must be part
+# of the derivation.
+, extraModules ? []
+}:
 
 stdenv.mkDerivation rec {
   name = "xsecurelock-${version}";
@@ -19,6 +38,13 @@ stdenv.mkDerivation rec {
     apacheHttpd imagemagick pamtester
   ];
 
+  # Allow adding extra modules to the helper directory
+  postInstall =
+    let
+      copyHelper = path: "cp -v ${path} $out/libexec/xsecurelock/";
+    in
+      builtins.concatStringsSep "\n" (map copyHelper extraModules);
+
   configureFlags = [
     "--with-pam-service-name=login"
     "--with-xscreensaver=${xscreensaver}/libexec/xscreensaver"
