From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wireshark: install documentation to own directory
Date: Mon, 23 Mar 2020 22:16:34 +0000
Message-ID: <83248.patch.fa8623713c26@nixpkgs.nixlore.dev>
In-Reply-To: <83248@nixpkgs.nixlore.dev>
References: <83248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83248/commits/fa8623713c26fde40dba55fe91ecb7bd68430087
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the documentation files would end up directly under
`share/doc`.
---
 pkgs/applications/networking/sniffers/wireshark/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
index fe84787c21a7..e729a8805510 100644
--- a/pkgs/applications/networking/sniffers/wireshark/default.nix
+++ b/pkgs/applications/networking/sniffers/wireshark/default.nix
@@ -12,10 +12,10 @@ with stdenv.lib;
 let
   version = "3.2.2";
   variant = if withQt then "qt" else "cli";
+  pname = "wireshark-${variant}";
 
 in stdenv.mkDerivation {
-  pname = "wireshark-${variant}";
-  inherit version;
+  inherit pname version;
   outputs = [ "out" "dev" ];
 
   src = fetchurl {
@@ -28,6 +28,7 @@ in stdenv.mkDerivation {
     "-DENABLE_APPLICATION_BUNDLE=${if withQt && stdenv.isDarwin then "ON" else "OFF"}"
     # Fix `extcap` and `plugins` paths. See https://bugs.wireshark.org/bugzilla/show_bug.cgi?id=16444
     "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_DOCDIR=share/doc/${pname}"
   ];
 
   nativeBuildInputs = [
