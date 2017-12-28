From: "Renzo Carbonara" <gnuk0001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electrum: Add QT_QPA_PLATFORM_PLUGIN_PATH
Date: Thu, 28 Dec 2017 20:04:51 +0000
Message-ID: <33146.patch.98246366e7a5@nixpkgs.nixlore.dev>
In-Reply-To: <33146@nixpkgs.nixlore.dev>
References: <33146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33146/commits/98246366e7a59b969ce8af2db1eaa478e8f88379
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes an error that prevents the program from starting:

 "This application failed to start because it could
  not find or load the Qt platform plugin"
---
 pkgs/applications/misc/electrum/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index a339770ba588..3e62e07ab51a 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, python3, python3Packages }:
+{ stdenv, fetchurl, python3, python3Packages, qt5 }:
 
 python3Packages.buildPythonApplication rec {
   name = "electrum-${version}";
@@ -48,6 +48,10 @@ python3Packages.buildPythonApplication rec {
 
     substituteInPlace $out/share/applications/electrum.desktop \
       --replace "Exec=electrum %u" "Exec=$out/bin/electrum %u"
+
+    mv $out/bin/electrum $out/bin/.electrum-no-qt
+    makeWrapper $out/bin/.electrum-no-qt $out/bin/electrum \
+      --set QT_QPA_PLATFORM_PLUGIN_PATH ${qt5.qtbase.bin}/lib/qt-*/plugins/platforms
   '';
 
   doCheck = false;
