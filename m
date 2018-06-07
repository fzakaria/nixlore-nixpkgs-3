From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] fcitx-unikey: split name into pname and version
Date: Thu, 07 Jun 2018 11:24:20 +0000
Message-ID: <41627.patch.b03d631747d6@nixpkgs.nixlore.dev>
In-Reply-To: <41627@nixpkgs.nixlore.dev>
References: <41627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41627/commits/b03d631747d6a3287645b9e6e8fe8789827a6b8e
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx/fcitx-configtool.nix | 3 ++-
 pkgs/top-level/all-packages.nix                    | 6 ++++++
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/fcitx/fcitx-configtool.nix b/pkgs/tools/inputmethods/fcitx/fcitx-configtool.nix
index b1b1a8c5eb0b..d82841f2efda 100644
--- a/pkgs/tools/inputmethods/fcitx/fcitx-configtool.nix
+++ b/pkgs/tools/inputmethods/fcitx/fcitx-configtool.nix
@@ -1,7 +1,8 @@
 { stdenv, fetchFcitxSource, makeWrapper, pkgconfig, cmake, fcitx, gtk3, isocodes, gnome3 }:
 
 stdenv.mkDerivation rec {
-  name = "fcitx-configtool-0.4.9";
+  pname = "fcitx-configtool";
+  version = "0.4.9";
 
   meta = with stdenv.lib; {
     description = "GTK-based config tool for Fcitx";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e50915e950f..68fb0fc42c32 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2295,6 +2295,12 @@ with pkgs;
     plugins = [];
   };
 
+  fetchFcitxSource = {pname, version, sha256}:
+    fetchurl {
+      inherit sha256;
+      url = "http://download.fcitx-im.org/${pname}/${pname}-${version}.tar.xz";
+    };
+
   fcitx-engines = recurseIntoAttrs {
 
     anthy = callPackage ../tools/inputmethods/fcitx-engines/fcitx-anthy { };
