From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] systemd: Remove hard dependency on bash
Date: Mon, 04 Nov 2019 22:31:00 +0000
Message-ID: <72802.patch.fee4b27bbcf5@nixpkgs.nixlore.dev>
In-Reply-To: <72802@nixpkgs.nixlore.dev>
References: <72802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72802/commits/fee4b27bbcf5b2aeaf5542c7b7162226dbfc0c13
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* The debug shell is bash by default, but make it configurable, so that
  ash from busybox can be used instead, for example.
---
 pkgs/os-specific/linux/systemd/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index bcc7c99500a5..38f2517fccc4 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -37,6 +37,7 @@
 , withImportd ? true
 
 , bashInteractive
+, debugShell ? "${bashInteractive}/bin/bash"
 
 , libxslt, docbook_xsl, docbook_xml_dtd_42, docbook_xml_dtd_45
 }:
@@ -127,7 +128,7 @@ stdenv.mkDerivation {
     "-Dloadkeys-path=${kbd}/bin/loadkeys"
     "-Dsetfont-path=${kbd}/bin/setfont"
     "-Dtty-gid=3" # tty in NixOS has gid 3
-    "-Ddebug-shell=${bashInteractive}/bin/bash"
+    "-Ddebug-shell=${debugShell}"
 
     "-Ddbuspolicydir=${placeholder "out"}/share/dbus-1/system.d"
     "-Ddbussessionservicedir=${placeholder "out"}/share/dbus-1/services"
