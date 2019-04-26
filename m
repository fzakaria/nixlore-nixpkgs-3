From: "Ambroz Bizjak" <abizjak.pro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdk-pixbuf: Use a different GDK_PIXBUF_MODULE_FILE environment variable on 32-bit and 64-bit systems.
Date: Fri, 26 Apr 2019 09:38:52 +0000
Message-ID: <60254.patch.96f1e7d4271f@nixpkgs.nixlore.dev>
In-Reply-To: <60254@nixpkgs.nixlore.dev>
References: <60254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60254/commits/96f1e7d4271faf8b5e0286fe1501d1a150133703
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pull request #42562 caused a regression that running a 32-bit program that uses
gdk-pixbuf would result in a crash because it would try to load a 64-bit
library and fail. This change fixes this issue by patching gdk-pixbuf and many
places where this variable is defined to use different variable names on
32-bit and 64-bit systems.
---
 doc/stdenv.xml                                   |  2 +-
 .../lightdm-greeters/enso-os.nix                 |  2 +-
 .../display-managers/lightdm-greeters/gtk.nix    |  2 +-
 nixos/modules/services/x11/gdk-pixbuf.nix        |  4 ++--
 pkgs/applications/audio/pavucontrol/default.nix  |  6 +++---
 pkgs/applications/editors/howl/default.nix       |  2 +-
 pkgs/applications/graphics/ahoviewer/default.nix |  2 +-
 pkgs/applications/graphics/gimp/default.nix      |  2 +-
 pkgs/applications/graphics/shutter/default.nix   |  2 +-
 pkgs/applications/graphics/vimiv/default.nix     |  2 +-
 pkgs/applications/misc/batti/default.nix         |  6 +++---
 pkgs/applications/misc/dunst/default.nix         |  2 +-
 pkgs/applications/misc/pdfpc/default.nix         |  2 +-
 .../remote/citrix-receiver/default.nix           |  4 +++-
 pkgs/applications/office/paperwork/default.nix   |  2 +-
 pkgs/applications/office/tryton/default.nix      |  2 +-
 pkgs/applications/video/key-mon/default.nix      |  2 +-
 .../window-managers/awesome/default.nix          |  2 +-
 .../build-support/setup-hooks/wrap-gapps-hook.sh |  4 ++--
 pkgs/desktops/maxx/default.nix                   |  4 ++--
 .../compilers/cudatoolkit/default.nix            |  6 +++---
 .../libraries/flatpak/unset-env-vars.patch       |  4 +++-
 .../development/libraries/gdk-pixbuf/default.nix | 16 ++++++++++++++++
 .../libraries/gdk-pixbuf/setup-hook.sh           | 11 +++++++----
 pkgs/development/libraries/librsvg/default.nix   |  2 +-
 pkgs/misc/drivers/sc-controller/default.nix      |  3 ---
 pkgs/misc/solfege/default.nix                    |  2 +-
 pkgs/tools/inputmethods/ibus/wrapper.nix         |  6 +++---
 28 files changed, 63 insertions(+), 43 deletions(-)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index 0435362306ba..0dfe45f9f82e 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -2563,7 +2563,7 @@ addEnvHooks "$hostOffset" myBashFunction
      </term>
      <listitem>
       <para>
-       Exports <envar>GDK_PIXBUF_MODULE_FILE</envar> environment variable to
+       Exports <envar>GDK_PIXBUF_MODULE_FILE32/64</envar> environment variable to
        the builder. Add librsvg package to <varname>buildInputs</varname> to
        get svg support.
       </para>
diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/enso-os.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/enso-os.nix
index de128809ce30..6d822ad16dde 100644
--- a/nixos/modules/services/x11/display-managers/lightdm-greeters/enso-os.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm-greeters/enso-os.nix
@@ -20,7 +20,7 @@ let
       makeWrapper ${pkgs.lightdm-enso-os-greeter}/bin/pantheon-greeter \
         $out/greeter \
         --prefix PATH : "${pkgs.glibc.bin}/bin" \
-        --set GDK_PIXBUF_MODULE_FILE "${pkgs.librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache" \
+        --set ${pkgs.gdk_pixbuf.moduleFileVar} "${pkgs.librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache" \
         --set GTK_PATH "${theme}:${pkgs.gtk3.out}" \
         --set GTK_EXE_PREFIX "${theme}" \
         --set GTK_DATA_PREFIX "${theme}" \
diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
index 5b280b024233..2c4015a1b872 100644
--- a/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
@@ -26,7 +26,7 @@ let
       makeWrapper ${pkgs.lightdm_gtk_greeter}/sbin/lightdm-gtk-greeter \
         $out/greeter \
         --prefix PATH : "${lib.getBin pkgs.stdenv.cc.libc}/bin" \
-        --set GDK_PIXBUF_MODULE_FILE "${pkgs.librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache" \
+        --set ${pkgs.gdk_pixbuf.moduleFileVar} "${pkgs.librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache" \
         --set GTK_PATH "${theme}:${pkgs.gtk3.out}" \
         --set GTK_EXE_PREFIX "${theme}" \
         --set GTK_DATA_PREFIX "${theme}" \
diff --git a/nixos/modules/services/x11/gdk-pixbuf.nix b/nixos/modules/services/x11/gdk-pixbuf.nix
index 2dc8eabd95a7..81d635514013 100644
--- a/nixos/modules/services/x11/gdk-pixbuf.nix
+++ b/nixos/modules/services/x11/gdk-pixbuf.nix
@@ -36,10 +36,10 @@ in
 
   # If there is any package configured in modulePackages, we generate the
   # loaders.cache based on that and set the environment variable
-  # GDK_PIXBUF_MODULE_FILE to point to it.
+  # GDK_PIXBUF_MODULE_FILE32/64 to point to it.
   config = mkIf (cfg.modulePackages != []) {
     environment.variables = {
-      GDK_PIXBUF_MODULE_FILE = "${loadersCache}";
+      "${pkgs.gdk_pixbuf.moduleFileVar}" = "${loadersCache}";
     };
   };
 }
diff --git a/pkgs/applications/audio/pavucontrol/default.nix b/pkgs/applications/audio/pavucontrol/default.nix
index ce2979a5e530..4ce7532f067e 100644
--- a/pkgs/applications/audio/pavucontrol/default.nix
+++ b/pkgs/applications/audio/pavucontrol/default.nix
@@ -1,5 +1,5 @@
 { fetchurl, stdenv, pkgconfig, intltool, libpulseaudio, gtkmm3
-, libcanberra-gtk3, makeWrapper, gnome3 }:
+, libcanberra-gtk3, makeWrapper, gnome3, librsvg }:
 
 stdenv.mkDerivation rec {
   pname = "pavucontrol";
@@ -12,12 +12,12 @@ stdenv.mkDerivation rec {
 
   preFixup = ''
     wrapProgram "$out/bin/pavucontrol" \
-     --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
+     --set $gdkPixbufModuleFileVar "''${!gdkPixbufModuleFileVar}" \
      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS"
   '';
 
   buildInputs = [ libpulseaudio gtkmm3 libcanberra-gtk3 makeWrapper
-                  gnome3.adwaita-icon-theme ];
+                  gnome3.adwaita-icon-theme librsvg ];
 
   nativeBuildInputs = [ pkgconfig intltool ];
 
diff --git a/pkgs/applications/editors/howl/default.nix b/pkgs/applications/editors/howl/default.nix
index 8f75eda7ef70..7fb4562fbb93 100644
--- a/pkgs/applications/editors/howl/default.nix
+++ b/pkgs/applications/editors/howl/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   # Required for the program to properly load its SVG assets
   postInstall = ''
     wrapProgram $out/bin/howl \
-      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
+      --set $gdkPixbufModuleFileVar "''${!gdkPixbufModuleFileVar}"
   '';
 
   meta = {
diff --git a/pkgs/applications/graphics/ahoviewer/default.nix b/pkgs/applications/graphics/ahoviewer/default.nix
index 5210af4df7ad..b713305f1058 100644
--- a/pkgs/applications/graphics/ahoviewer/default.nix
+++ b/pkgs/applications/graphics/ahoviewer/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
   postInstall = ''
     wrapProgram $out/bin/ahoviewer \
     --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0" \
-    --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
+    --set $gdkPixbufModuleFileVar "''${!gdkPixbufModuleFileVar}"
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index 657a9dd27e50..1c4146836f46 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -52,7 +52,7 @@ in stdenv.mkDerivation rec {
     wrapPythonProgramsIn $out/lib/gimp/${passthru.majorVersion}/plug-ins/
     wrapProgram $out/bin/gimp-${stdenv.lib.versions.majorMinor version} \
       --prefix PYTHONPATH : "$PYTHONPATH" \
-      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
+      --set $gdkPixbufModuleFileVar "''${!gdkPixbufModuleFileVar}"
   '';
 
   passthru = rec {
diff --git a/pkgs/applications/graphics/shutter/default.nix b/pkgs/applications/graphics/shutter/default.nix
index 5800fb6df3cf..37ee519b24fb 100644
--- a/pkgs/applications/graphics/shutter/default.nix
+++ b/pkgs/applications/graphics/shutter/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
       --set PERL5LIB "${perlPackages.makePerlPath perlModules}" \
       --prefix PATH : "${imagemagick.out}/bin" \
       --suffix XDG_DATA_DIRS : "${hicolor-icon-theme}/share" \
-      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
+      --set $gdkPixbufModuleFileVar "''${!gdkPixbufModuleFileVar}"
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/applications/graphics/vimiv/default.nix b/pkgs/applications/graphics/vimiv/default.nix
index 5fc7e309f4df..8425cc3d4652 100644
--- a/pkgs/applications/graphics/vimiv/default.nix
+++ b/pkgs/applications/graphics/vimiv/default.nix
@@ -44,7 +44,7 @@ python3Packages.buildPythonApplication rec {
   makeWrapperArgs = [
     "--prefix GI_TYPELIB_PATH : \"$GI_TYPELIB_PATH\""
     "--suffix XDG_DATA_DIRS : \"$XDG_ICON_DIRS:$out/share\""
-    "--set GDK_PIXBUF_MODULE_FILE \"$GDK_PIXBUF_MODULE_FILE\""
+    "--set $gdkPixbufModuleFileVar \"\${!gdkPixbufModuleFileVar}\""
   ];
 
   postCheck = ''
diff --git a/pkgs/applications/misc/batti/default.nix b/pkgs/applications/misc/batti/default.nix
index 283e7f199071..e5bf5b51f24a 100644
--- a/pkgs/applications/misc/batti/default.nix
+++ b/pkgs/applications/misc/batti/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl
 , pkgconfig, gettext, pythonPackages
-, gtk2, gdk_pixbuf, upower
+, gtk2, gdk_pixbuf, librsvg, upower
 , makeWrapper }:
 
 let
@@ -16,7 +16,7 @@ in stdenv.mkDerivation rec {
   };
 
   buildInputs = with stdenv.lib;
-  [ pkgconfig gettext python gtk2 pygtk dbus-python gdk_pixbuf upower makeWrapper ];
+  [ pkgconfig gettext python gtk2 pygtk dbus-python gdk_pixbuf librsvg upower makeWrapper ];
 
   configurePhase = "true";
 
@@ -28,7 +28,7 @@ in stdenv.mkDerivation rec {
     python setup.py install --prefix $out
     wrapProgram "$out/bin/batti" \
       --set PYTHONPATH "$PYTHONPATH:$(toPythonPath $out)" \
-      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
+      --set $gdkPixbufModuleFileVar "''${!gdkPixbufModuleFileVar}" \
       --prefix XDG_DATA_DIRS : "$out/share:$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH"
   '';
 
diff --git a/pkgs/applications/misc/dunst/default.nix b/pkgs/applications/misc/dunst/default.nix
index 309d4d54ae5e..ef96150863d5 100644
--- a/pkgs/applications/misc/dunst/default.nix
+++ b/pkgs/applications/misc/dunst/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     install -Dm755 dunstify $out/bin
   '' + ''
     wrapProgram $out/bin/dunst \
-      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
+      --set $gdkPixbufModuleFileVar "''${!gdkPixbufModuleFileVar}"
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/applications/misc/pdfpc/default.nix b/pkgs/applications/misc/pdfpc/default.nix
index 0e424a97d8dd..0c54c23b3ed1 100644
--- a/pkgs/applications/misc/pdfpc/default.nix
+++ b/pkgs/applications/misc/pdfpc/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     wrapProgram $out/bin/pdfpc \
-      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
+      --set $gdkPixbufModuleFileVar "''${!gdkPixbufModuleFileVar}"
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/applications/networking/remote/citrix-receiver/default.nix b/pkgs/applications/networking/remote/citrix-receiver/default.nix
index d6e25ae4e7b5..4a3996983886 100644
--- a/pkgs/applications/networking/remote/citrix-receiver/default.nix
+++ b/pkgs/applications/networking/remote/citrix-receiver/default.nix
@@ -13,6 +13,7 @@
 , gtk2
 , atk
 , gdk_pixbuf
+, librsvg
 , cairo
 , pango
 , gnome3
@@ -101,6 +102,7 @@ let
         file
         gtk2
         gdk_pixbuf
+        librsvg
       ];
 
       libPath = stdenv.lib.makeLibraryPath [
@@ -185,7 +187,7 @@ let
           --add-flags "-icaroot $ICAInstDir" \
           --set ICAROOT "$ICAInstDir" \
           --set GTK_PATH "${gtk2.out}/lib/gtk-2.0:${gnome3.gnome-themes-extra}/lib/gtk-2.0" \
-          --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
+          --set $gdkPixbufModuleFileVar "''${!gdkPixbufModuleFileVar}" \
           --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
           --set LD_LIBRARY_PATH "$libPath" \
           --set NIX_REDIRECTS "/usr/share/zoneinfo=${tzdata}/share/zoneinfo:/etc/zoneinfo=${tzdata}/share/zoneinfo:/etc/timezone=$ICAInstDir/timezone"
diff --git a/pkgs/applications/office/paperwork/default.nix b/pkgs/applications/office/paperwork/default.nix
index 401d3be3128b..f3686469f7a8 100644
--- a/pkgs/applications/office/paperwork/default.nix
+++ b/pkgs/applications/office/paperwork/default.nix
@@ -66,7 +66,7 @@ python3Packages.buildPythonApplication rec {
 
   makeWrapperArgs = [
     "--set GI_TYPELIB_PATH \"$GI_TYPELIB_PATH\""
-    "--set GDK_PIXBUF_MODULE_FILE \"$GDK_PIXBUF_MODULE_FILE\""
+    "--set $gdkPixbufModuleFileVar \"\${!gdkPixbufModuleFileVar}\""
     "--prefix XDG_DATA_DIRS : \"$out/share\""
     "--suffix XDG_DATA_DIRS : \"$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH\""
   ];
diff --git a/pkgs/applications/office/tryton/default.nix b/pkgs/applications/office/tryton/default.nix
index 4422aaa2b448..46c749e289ca 100644
--- a/pkgs/applications/office/tryton/default.nix
+++ b/pkgs/applications/office/tryton/default.nix
@@ -37,7 +37,7 @@ python2Packages.buildPythonApplication rec {
     goocanvas2
   ];
   makeWrapperArgs = [
-    ''--set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"''
+    ''--set $gdkPixbufModuleFileVar "''${!gdkPixbufModuleFileVar}"''
     ''--set GI_TYPELIB_PATH "$GI_TYPELIB_PATH"''
     ''--suffix XDG_DATA_DIRS : "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH"''
   ];
diff --git a/pkgs/applications/video/key-mon/default.nix b/pkgs/applications/video/key-mon/default.nix
index bc6cd015b865..bbaec5ba2cba 100644
--- a/pkgs/applications/video/key-mon/default.nix
+++ b/pkgs/applications/video/key-mon/default.nix
@@ -16,7 +16,7 @@ pythonPackages.buildPythonApplication rec {
   doCheck = false;
 
   preFixup = ''
-      export makeWrapperArgs="--set GDK_PIXBUF_MODULE_FILE $GDK_PIXBUF_MODULE_FILE"
+      export makeWrapperArgs="--set $gdkPixbufModuleFileVar \"''${!gdkPixbufModuleFileVar}\""
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
index 364771de80fd..126aea8160c7 100644
--- a/pkgs/applications/window-managers/awesome/default.nix
+++ b/pkgs/applications/window-managers/awesome/default.nix
@@ -47,7 +47,7 @@ with luaPackages; stdenv.mkDerivation rec {
 
   postInstall = ''
     wrapProgram $out/bin/awesome \
-      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
+      --set $gdkPixbufModuleFileVar "''${!gdkPixbufModuleFileVar}" \
       --add-flags '--search ${lgi}/lib/lua/${lua.luaversion}' \
       --add-flags '--search ${lgi}/share/lua/${lua.luaversion}' \
       --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh
index 906b1db9d10e..2adffc4c2784 100644
--- a/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh
+++ b/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh
@@ -14,8 +14,8 @@ wrapGAppsHook() {
   [ -z "$wrapGAppsHookHasRun" ] || return 0
   wrapGAppsHookHasRun=1
 
-  if [ -n "$GDK_PIXBUF_MODULE_FILE" ]; then
-    gappsWrapperArgs+=(--set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE")
+  if [ -n "${!gdkPixbufModuleFileVar}" ]; then
+    gappsWrapperArgs+=(--set $gdkPixbufModuleFileVar "${!gdkPixbufModuleFileVar}")
   fi
 
   if [ -n "$XDG_ICON_DIRS" ]; then
diff --git a/pkgs/desktops/maxx/default.nix b/pkgs/desktops/maxx/default.nix
index 5edebb39be41..11d60a468b81 100644
--- a/pkgs/desktops/maxx/default.nix
+++ b/pkgs/desktops/maxx/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     stdenv.cc.cc libX11 libXext libXi libXau libXrender libXft libXmu libSM libXcomposite libXfixes libXpm
     libXinerama libXdamage libICE libXtst libXaw fontconfig pango cairo glib libxml2 atk gtk2
-    gdk_pixbuf libGL ncurses5
+    gdk_pixbuf libGL ncurses5 librsvg
   ];
 
   buildPhase = ''
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
 
     wrapProgram $maxx/etc/skel/Xsession.dt \
       --prefix GTK_PATH : "${gtk-engine-murrine}/lib/gtk-2.0:${gtk_engines}/lib/gtk-2.0" \
-      --prefix GDK_PIXBUF_MODULE_FILE : "$(echo ${librsvg.out}/lib/gdk-pixbuf-2.0/*/loaders.cache)"
+      --set $gdkPixbufModuleFileVar "''${!gdkPixbufModuleFileVar}"
 
     while IFS= read -r -d ''$'\0' i; do
       if isExecutable "$i"; then
diff --git a/pkgs/development/compilers/cudatoolkit/default.nix b/pkgs/development/compilers/cudatoolkit/default.nix
index e2c3c8fe587b..43ed7f85d750 100644
--- a/pkgs/development/compilers/cudatoolkit/default.nix
+++ b/pkgs/development/compilers/cudatoolkit/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, makeWrapper, fetchurl, requireFile, perl, ncurses5, expat, python27, zlib
 , gcc48, gcc49, gcc5, gcc6, gcc7
-, xorg, gtk2, gdk_pixbuf, glib, fontconfig, freetype, unixODBC, alsaLib, glibc
+, xorg, gtk2, gdk_pixbuf, librsvg, glib, fontconfig, freetype, unixODBC, alsaLib, glibc
 }:
 
 let
@@ -40,7 +40,7 @@ let
       outputs = [ "out" "lib" "doc" ];
 
       nativeBuildInputs = [ perl makeWrapper ];
-      buildInputs = [ gdk_pixbuf ]; # To get $GDK_PIXBUF_MODULE_FILE via setup-hook
+      buildInputs = [ gdk_pixbuf librsvg ]; # To get $gdkPixbufModuleFileVar via setup-hook
       runtimeDependencies = [
         ncurses5 expat python zlib glibc
         xorg.libX11 xorg.libXext xorg.libXrender xorg.libXt xorg.libXtst xorg.libXi xorg.libXext
@@ -126,7 +126,7 @@ let
       postInstall = ''
         for b in nvvp nsight; do
           wrapProgram "$out/bin/$b" \
-            --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
+            --set $gdkPixbufModuleFileVar "''${!gdkPixbufModuleFileVar}"
         done
       '';
 
diff --git a/pkgs/development/libraries/flatpak/unset-env-vars.patch b/pkgs/development/libraries/flatpak/unset-env-vars.patch
index 798e388b23c2..f45315285d64 100644
--- a/pkgs/development/libraries/flatpak/unset-env-vars.patch
+++ b/pkgs/development/libraries/flatpak/unset-env-vars.patch
@@ -1,10 +1,12 @@
 --- a/common/flatpak-run.c
 +++ b/common/flatpak-run.c
-@@ -1192,6 +1192,7 @@ static const ExportData default_exports[] = {
+@@ -1192,6 +1192,9 @@ static const ExportData default_exports[] = {
    {"PERLLIB", NULL},
    {"PERL5LIB", NULL},
    {"XCURSOR_PATH", NULL},
 +  {"GDK_PIXBUF_MODULE_FILE", NULL},
++  {"GDK_PIXBUF_MODULE_FILE32", NULL},
++  {"GDK_PIXBUF_MODULE_FILE64", NULL},
  };
  
  static const ExportData no_ld_so_cache_exports[] = {
diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
index d98d9e8107e9..1687b713a9a3 100644
--- a/pkgs/development/libraries/gdk-pixbuf/default.nix
+++ b/pkgs/development/libraries/gdk-pixbuf/default.nix
@@ -5,6 +5,15 @@
 let
   pname = "gdk-pixbuf";
   version = "2.38.1";
+
+  # The library checks for the GDK_PIXBUF_MODULE_FILE environment variable to find
+  # the cache file that specifies supported image formats and associated libraries.
+  # We patch the code to use a different variable name on 32-bit and 64-bit systems
+  # (GDK_PIXBUF_MODULE_FILE32/64) to prevent 32-bit programs from trying to load
+  # 64-bit plugins.
+  origModuleFileVar = "GDK_PIXBUF_MODULE_FILE";
+  moduleFileVar = origModuleFileVar + (if stdenv.is64bit then "64" else "32");
+
 in stdenv.mkDerivation rec {
   name = "${pname}-${version}";
 
@@ -41,11 +50,16 @@ in stdenv.mkDerivation rec {
     "-Dgio_sniffing=false"
   ];
 
+  # For substitution in setup-hook.sh.
+  gdkPixbufModuleFileVar = moduleFileVar;
+
   postPatch = ''
     chmod +x build-aux/* # patchShebangs only applies to executables
     patchShebangs build-aux
 
     substituteInPlace tests/meson.build --subst-var-by installedtestsprefix "$installedTests"
+
+    find . -type f -print0 | xargs -0 sed -i 's/${origModuleFileVar}/${moduleFileVar}/g'
   '';
 
   postInstall =
@@ -88,6 +102,8 @@ in stdenv.mkDerivation rec {
 
     # gdk_pixbuf_moduledir variable from gdk-pixbuf-2.0.pc
     moduleDir = "lib/gdk-pixbuf-2.0/2.10.0/loaders";
+
+    inherit moduleFileVar;
   };
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/libraries/gdk-pixbuf/setup-hook.sh b/pkgs/development/libraries/gdk-pixbuf/setup-hook.sh
index 5a7dcd792996..c9675415e075 100644
--- a/pkgs/development/libraries/gdk-pixbuf/setup-hook.sh
+++ b/pkgs/development/libraries/gdk-pixbuf/setup-hook.sh
@@ -1,14 +1,17 @@
+# Expose this, for example to use when generating wrappers.
+export gdkPixbufModuleFileVar="@gdkPixbufModuleFileVar@"
+
 findGdkPixbufLoaders() {
 
 	# choose the longest loaders.cache
 	local loadersCache="$1/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"
 	if [ -f "$loadersCache" ]; then
-		if [ -f "$GDK_PIXBUF_MODULE_FILE" ]; then
-			if [ $(cat "$loadersCache"|wc -l) -gt $(cat "$GDK_PIXBUF_MODULE_FILE"|wc -l) ]; then
-				export GDK_PIXBUF_MODULE_FILE="$loadersCache"
+		if [ -f "${@gdkPixbufModuleFileVar@}" ]; then
+			if [ $(cat "$loadersCache"|wc -l) -gt $(cat "$@gdkPixbufModuleFileVar@"|wc -l) ]; then
+				export @gdkPixbufModuleFileVar@="$loadersCache"
 			fi
 		else
-			export GDK_PIXBUF_MODULE_FILE="$loadersCache"
+			export @gdkPixbufModuleFileVar@="$loadersCache"
 		fi
 	fi
 
diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
index d46c7f7367a8..67d0d8ecc710 100644
--- a/pkgs/development/libraries/librsvg/default.nix
+++ b/pkgs/development/libraries/librsvg/default.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   # It wants to add loaders and update the loaders.cache in gdk-pixbuf
   # Patching the Makefiles to it creates rsvg specific loaders and the
   # relevant loader.cache here.
-  # The loaders.cache can be used by setting GDK_PIXBUF_MODULE_FILE to
+  # The loaders.cache can be used by setting $gdkPixbufModuleFileVar to
   # point to this file in a wrapper.
   postConfigure = ''
     GDK_PIXBUF=$out/lib/gdk-pixbuf-2.0/2.10.0
diff --git a/pkgs/misc/drivers/sc-controller/default.nix b/pkgs/misc/drivers/sc-controller/default.nix
index 764e60ac13ba..9120b085a53e 100644
--- a/pkgs/misc/drivers/sc-controller/default.nix
+++ b/pkgs/misc/drivers/sc-controller/default.nix
@@ -34,9 +34,6 @@ buildPythonApplication rec {
 
   preFixup = ''
     gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "$LD_LIBRARY_PATH")
-    # gdk-pixbuf setup hook can not choose between propagated librsvg
-    # and our librsvg with GObject introspection.
-    GDK_PIXBUF_MODULE_FILE=$(echo ${librsvg}/lib/gdk-pixbuf-2.0/*/loaders.cache)
   '';
 
   postFixup = ''
diff --git a/pkgs/misc/solfege/default.nix b/pkgs/misc/solfege/default.nix
index 4fef8d080434..7f4dc736e3ef 100644
--- a/pkgs/misc/solfege/default.nix
+++ b/pkgs/misc/solfege/default.nix
@@ -33,7 +33,7 @@ in stdenv.mkDerivation rec {
       set -x
       wrapProgram "$out/bin/solfege" \
           --prefix PYTHONPATH ':' "$PYTHONPATH" \
-          --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
+           --set $gdkPixbufModuleFileVar "''${!gdkPixbufModuleFileVar}"
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/tools/inputmethods/ibus/wrapper.nix b/pkgs/tools/inputmethods/ibus/wrapper.nix
index 3196c5b4e8ac..9ccf9848d284 100644
--- a/pkgs/tools/inputmethods/ibus/wrapper.nix
+++ b/pkgs/tools/inputmethods/ibus/wrapper.nix
@@ -5,7 +5,7 @@
 let
   name = "ibus-with-plugins-" + (builtins.parseDrvName ibus.name).version;
   env = {
-    buildInputs = [ ibus ] ++ plugins;
+    buildInputs = [ ibus librsvg ] ++ plugins;
     nativeBuildInputs = [ lndir makeWrapper ];
     propagatedUserEnvPackages = [ hicolor-icon-theme ];
     paths = [ ibus ] ++ plugins;
@@ -23,7 +23,7 @@ let
 
     for prog in ibus; do
         wrapProgram "$out/bin/$prog" \
-          --set GDK_PIXBUF_MODULE_FILE ${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache \
+          --set $gdkPixbufModuleFileVar "''${!gdkPixbufModuleFileVar}" \
           --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH:$out/lib/girepository-1.0" \
           --prefix GIO_EXTRA_MODULES : "${stdenv.lib.getLib dconf}/lib/gio/modules" \
           --set IBUS_COMPONENT_PATH "$out/share/ibus/component/" \
@@ -42,7 +42,7 @@ let
 
     for prog in ibus-daemon; do
         wrapProgram "$out/bin/$prog" \
-          --set GDK_PIXBUF_MODULE_FILE ${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache \
+          --set $gdkPixbufModuleFileVar "''${!gdkPixbufModuleFileVar}" \
           --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH:$out/lib/girepository-1.0" \
           --prefix GIO_EXTRA_MODULES : "${stdenv.lib.getLib dconf}/lib/gio/modules" \
           --set IBUS_COMPONENT_PATH "$out/share/ibus/component/" \
