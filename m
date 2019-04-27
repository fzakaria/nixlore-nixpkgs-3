From: "Luke Sandell" <lasandell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wxwidgets: 3.1.0 -> 3.1.2
Date: Sat, 27 Apr 2019 16:25:25 +0000
Message-ID: <60331.patch.8cf10600353e@nixpkgs.nixlore.dev>
In-Reply-To: <60331@nixpkgs.nixlore.dev>
References: <60331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60331/commits/8cf10600353ec733e0080019c51403dadc2e105d
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wxwidgets/3.0/default.nix | 8 ++++----
 pkgs/development/libraries/wxwidgets/3.1/default.nix | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/wxwidgets/3.0/default.nix b/pkgs/development/libraries/wxwidgets/3.0/default.nix
index 948b261fe45e..6660d4a0eafb 100644
--- a/pkgs/development/libraries/wxwidgets/3.0/default.nix
+++ b/pkgs/development/libraries/wxwidgets/3.0/default.nix
@@ -3,7 +3,7 @@
 , xorgproto, gstreamer, gst-plugins-base, GConf, setfile
 , libGLSupported
 , withMesa ? libGLSupported, libGLU ? null, libGL ? null
-, compat24 ? false, compat26 ? true, unicode ? true
+, compat26 ? false, compat28 ? true, unicode ? true
 , withGtk2 ? true
 , withWebKit ? false, webkitgtk24x-gtk2 ? null, webkitgtk ? null
 , AGL ? null, Carbon ? null, Cocoa ? null, Kernel ? null, QTKit ? null
@@ -46,9 +46,9 @@ stdenv.mkDerivation rec {
   ];
 
   configureFlags =
-    [ "--disable-precomp-headers" "--enable-mediactrl"
-      (if compat24 then "--enable-compat24" else "--disable-compat24")
-      (if compat26 then "--enable-compat26" else "--disable-compat26") ]
+    [ "--disable-precomp-headers" "--enable-mediactrl" ]
+    ++ optional compat26 "--enable-compat26"
+    ++ optional (!compat28) "--disable-compat28"
     ++ optional unicode "--enable-unicode"
     ++ optional withMesa "--with-opengl"
     ++ optionals stdenv.isDarwin
diff --git a/pkgs/development/libraries/wxwidgets/3.1/default.nix b/pkgs/development/libraries/wxwidgets/3.1/default.nix
index 4b410a307bb4..a70ce13cba59 100644
--- a/pkgs/development/libraries/wxwidgets/3.1/default.nix
+++ b/pkgs/development/libraries/wxwidgets/3.1/default.nix
@@ -6,11 +6,11 @@ with stdenv.lib;
 
 wxGTK30.overrideAttrs (oldAttrs : rec {
     name = "wxwidgets-${version}";
-    version = "3.1.0";
+    version = "3.1.2";
     src = fetchFromGitHub {
         owner = "wxWidgets";
         repo = "wxWidgets";
         rev = "v${version}";
-        sha256 = "14kl1rsngm70v3mbyv1mal15iz2b18k97avjx8jn7s81znha1c7f";
+        sha256 = "0gfdhb7xq5vzasm7s1di39nchv42zsp0dmn4v6knzb7mgsb107wb";
     };
 })
\ No newline at end of file
