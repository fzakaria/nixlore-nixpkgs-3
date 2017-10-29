From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QEMU has no option to be compiled w/ GTK support
Date: Sun, 29 Oct 2017 18:58:41 +0000
Message-ID: <30889.c340285499@nixpkgs.nixlore.dev>
In-Reply-To: <30889@nixpkgs.nixlore.dev>
References: <30889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30889#issuecomment-340285499
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks easy to enable, just adding gtk3 and gettext as build dependencies:
```patch
From b91232e5738baf1aeb85f102128260ee26ee8407 Mon Sep 17 00:00:00 2001
From: Will Dietz <w@wdtz.org>
Date: Sun, 29 Oct 2017 13:24:30 -0500
Subject: [PATCH] qemu: optional gtk3 support, enable as qemuGraphical

---
 pkgs/applications/virtualization/qemu/default.nix | 2 ++
 pkgs/top-level/all-packages.nix                   | 1 +
 2 files changed, 3 insertions(+)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index cb0f772ada3..9b4b73db847 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -8,6 +8,7 @@
 , seccompSupport ? stdenv.isLinux, libseccomp
 , pulseSupport ? !stdenv.isDarwin, libpulseaudio
 , sdlSupport ? !stdenv.isDarwin, SDL
+, gtkSupport ? false, gtk3, gettext
 , vncSupport ? true, libjpeg, libpng
 , spiceSupport ? !stdenv.isDarwin, spice, spice_protocol
 , usbredirSupport ? spiceSupport, usbredir
@@ -47,6 +48,7 @@ stdenv.mkDerivation rec {
     ++ optionals numaSupport [ numactl ]
     ++ optionals pulseSupport [ libpulseaudio ]
     ++ optionals sdlSupport [ SDL ]
+    ++ optionals gtkSupport [ gtk3 gettext ]
     ++ optionals vncSupport [ libjpeg libpng ]
     ++ optionals spiceSupport [ spice_protocol spice ]
     ++ optionals usbredirSupport [ usbredir ]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 596051f4ea7..9727d6cd5d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16188,6 +16188,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices Cocoa;
     inherit (darwin.stubs) rez setfile;
   };
+  qemuGraphical = qemu.override { gtkSupport = true; };
 
   qgis = callPackage ../applications/gis/qgis {};
 
-- 
2.14.3
```
I'm not sure how we'd like this to be best integrated with use of QEMU in the tree but good news is it looks easy technically (tested that the result had working gtk support).

Thanks, BTW, didn't realize QEMU had a GTK GUI! :)
