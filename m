From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] cheese: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:52:26 +0000
Message-ID: <605511.patch.75c9c95c3206@nixpkgs.nixlore.dev>
In-Reply-To: <605511@nixpkgs.nixlore.dev>
References: <605511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605511/commits/75c9c95c3206a3b1d85210d9acdc3779493949c9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ch/cheese/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ch/cheese/package.nix b/pkgs/by-name/ch/cheese/package.nix
index fa7535f31756..b827b5c1d23d 100644
--- a/pkgs/by-name/ch/cheese/package.nix
+++ b/pkgs/by-name/ch/cheese/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   gettext,
   fetchurl,
+  gobject-introspection,
   wrapGAppsHook3,
   gnome-video-effects,
   libcanberra-gtk3,
@@ -47,11 +48,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-XyGFxMmeVN3yuLr2DIKBmVDlSVLhMuhjmHXz7cv49o4=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     appstream-glib
     docbook_xml_dtd_43
     docbook-xsl-nons
     gettext
+    gobject-introspection
     gtk-doc
     itstool
     libxml2
