From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] systemd: Remove unused dependencies
Date: Mon, 04 Nov 2019 22:30:57 +0000
Message-ID: <72802.patch.b4227bb23073@nixpkgs.nixlore.dev>
In-Reply-To: <72802@nixpkgs.nixlore.dev>
References: <72802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72802/commits/b4227bb23073c30d64cb1400cb6fc17f9ffa7181
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 9c32af23be1f..4128c750ec9b 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -3,7 +3,6 @@
 , ninja, meson, m4, pkgconfig, coreutils, gperf, getent
 , patchelf, perl, glibcLocales
 
-, intltool
 , gettext
 
 # Mandatory dependencies
@@ -69,7 +68,6 @@ in stdenv.mkDerivation {
       perl # to patch the libsystemd.so and remove dependencies on aarch64
 
       gettext
-      intltool
 
       libxslt docbook_xsl docbook_xml_dtd_42 docbook_xml_dtd_45
     ] ++ [
