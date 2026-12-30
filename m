From: "Vonfry" <dev@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nyxt: 3.12.0 -> 5.4.0
Date: Wed, 30 Dec 2026 14:22:16 +0000
Message-ID: <609452.patch.2f698a6327ca@nixpkgs.nixlore.dev>
In-Reply-To: <609452@nixpkgs.nixlore.dev>
References: <609452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609452/commits/2f698a6327ca2b9267305c139341fb6d89019b80
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: fx with gpt-6.3-astra
---
 nixos/tests/nyxt.nix             |   9 +-
 pkgs/by-name/ny/nyxt/package.nix | 244 +++++++++++++++++++++----------
 2 files changed, 172 insertions(+), 81 deletions(-)

diff --git a/nixos/tests/nyxt.nix b/nixos/tests/nyxt.nix
index b0e89a491774..c215ac3cd87c 100644
--- a/nixos/tests/nyxt.nix
+++ b/nixos/tests/nyxt.nix
@@ -10,10 +10,13 @@
 
   nodes.machine = {
     imports = [
-      # sets up x11 with autologin
+      ./common/user-account.nix
       ./common/x11.nix
     ];
 
+    # Chromium's sandbox requires an unprivileged user.
+    test-support.displayManager.auto.user = "alice";
+    environment.variables.XAUTHORITY = "/home/alice/.Xauthority";
     environment.systemPackages = with pkgs; [ nyxt ];
 
     # not enough memory for the allocation
@@ -29,7 +32,7 @@
       machine.wait_for_x()
 
       with subtest("Wait until Nyxt has finished loading the Valgrind docs page"):
-        machine.execute("xterm -e 'nyxt file://${pkgs.valgrind.doc}/share/doc/valgrind/html/index.html' >&2 &");
-        machine.wait_for_window("nyxt")
+        machine.execute("runuser -u alice -- xterm -e nyxt file://${pkgs.valgrind.doc}/share/doc/valgrind/html/index.html >&2 &")
+        machine.wait_for_text("Valgrind Documentation")
     '';
 }
diff --git a/pkgs/by-name/ny/nyxt/package.nix b/pkgs/by-name/ny/nyxt/package.nix
index b2139c51e34c..3a8c012228bd 100644
--- a/pkgs/by-name/ny/nyxt/package.nix
+++ b/pkgs/by-name/ny/nyxt/package.nix
@@ -1,117 +1,205 @@
 {
-  stdenv,
   lib,
-  testers,
-  wrapGAppsHook3,
-  fetchzip,
-  sbcl_2_4_6,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  cef-binary,
+  cmake,
   pkg-config,
-  libfixposix,
-  gobject-introspection,
+  sbcl,
+  wayland-scanner,
+  wrapGAppsHook3,
+  enchant,
   gsettings-desktop-schemas,
-  glib-networking,
-  gtk3,
-  glib,
-  gdk-pixbuf,
-  cairo,
-  pango,
-  webkitgtk_4_1,
+  libffi,
+  libfixposix,
+  libghostty-vt,
+  libGL,
+  libx11,
+  libxcb,
+  libxext,
   openssl,
   sqlite,
-  gst_all_1,
+  wayland,
+  xdg-user-dirs,
   xdg-utils,
-  xclip,
-  wl-clipboard,
-  nix-update-script,
+  testers,
   nixosTests,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nyxt";
-  version = "3.12.0";
+let
+  version = "5.4.0";
 
-  src = fetchzip {
-    url = "https://github.com/atlas-engineer/nyxt/releases/download/${finalAttrs.version}/nyxt-${finalAttrs.version}-source-with-submodules.tar.xz";
-    hash = "sha256-T5p3OaWp28rny81ggdE9iXffmuh6wt6XSuteTOT8FLI=";
-    stripRoot = false;
+  src = fetchFromGitHub {
+    owner = "atlas-engineer";
+    repo = "nyxt";
+    tag = version;
+    hash = "sha256-3ig6vgY46/NXK02mkVQjMDiR1zYL80JNnPg0DT4MDuQ=";
   };
 
-  nativeBuildInputs = [ wrapGAppsHook3 ];
+  # Fetch dependencies with upstream ocicl packages instead of manual
+  # generations.
+  # Remove this when we have something like ocicl2nix.
+  ocicl = fetchurl {
+    url = "https://github.com/atlas-engineer/nyxt/releases/download/${version}/nyxt-${version}-ocicl.tar.gz";
+    hash = "sha256-xUdZ9kVXHItFMCb9CL6aH0RKlNfQ8O44Lm1peyDZBYI=";
+  };
 
-  buildInputs = [
-    sbcl_2_4_6
-    # for groveller
-    pkg-config
+  # CFFI loads these by soname both when building and when starting the SBCL image.
+  libraryPath = lib.makeLibraryPath [
+    enchant
+    libffi
     libfixposix
-    # for gappsWrapper
-    gobject-introspection
-    gsettings-desktop-schemas
-    glib-networking
-    gtk3
-    gst_all_1.gstreamer
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
-  ];
-
-  # for cffi
-  env.LD_LIBRARY_PATH = lib.makeLibraryPath [
-    glib
-    gobject-introspection
-    gdk-pixbuf
-    cairo
-    pango
-    gtk3
-    webkitgtk_4_1
     openssl
     sqlite
+  ];
+  binPath = lib.makeBinPath [
+    xdg-user-dirs
+    xdg-utils
+  ];
+
+  # Nyxt needs Atlas Engineer's CEF patches, including CaptureDocumentPreview.
+  cef = cef-binary.overrideAttrs (
+    finalAttrs: _: {
+      version = "150.0.22";
+      gitRevision = "c1a097e";
+      chromiumVersion = "150.0.7871.256";
+      src =
+        let
+          release = "${finalAttrs.version}%2Bg${finalAttrs.gitRevision}%2Bchromium-${finalAttrs.chromiumVersion}";
+        in
+        fetchurl {
+          url = "https://github.com/atlas-engineer/cef/releases/download/${release}/cef_binary_${release}_linux64_minimal.tar.bz2";
+          hash = "sha256-sK/HUMkh9GnR0dzgRR52LYDnDqPugOMhymZma/TOFm8=";
+        };
+      postInstall = ''
+        patchelf --add-rpath ${
+          lib.makeLibraryPath [
+            libGL
+            libx11
+            libxcb
+            libxext
+          ]
+        } "$out/Release/libGLESv2.so"
+      '';
+    }
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nyxt";
+  inherit version;
+
+  srcs = [
+    src
+    ocicl
+  ];
+  sourceRoot = src.name;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    sbcl
+    wayland-scanner
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    # CEF loads GTK3 dynamically.
+    gsettings-desktop-schemas
+    libffi
     libfixposix
+    # cl-clipboard needs these.
+    libx11
+    wayland
   ];
 
-  postConfigure = ''
-    export CL_SOURCE_REGISTRY="$(pwd)/_build//"
-    export ASDF_OUTPUT_TRANSLATIONS="$(pwd):$(pwd)"
-    export PREFIX="$out"
-    export NYXT_VERSION="$version"
+  dontUseCmakeConfigure = true;
+  # Stripping the executable would destroy the embedded SBCL image.
+  dontStrip = true;
+
+  postUnpack = ''
+    mv ocicl "$sourceRoot/"
+  '';
+
+  postPatch = ''
+    # Use the local ASDF registry instead of loading the OCICL runtime.
+    sed -i '/OCICL_RUNTIME/d; /ocicl-runtime:/d' makefile
+
+    # Keep CFFI's search path local to SBCL and collect garbage before saving the image.
+    substituteInPlace makefile \
+      --replace-fail '$(LISP) $(LISP_FLAGS)' 'LD_LIBRARY_PATH=${libraryPath} $(LISP) $(LISP_FLAGS)' \
+      --replace-fail '(nyxt:prepare-relocatable-libraries)' '(progn (nyxt:prepare-relocatable-libraries) (sb-ext:gc :full t))'
+
+    # The development defaults point into the build tree and disable sandboxing.
+    substituteInPlace ocicl/cl-cef-*/source/lisp/core.lisp \
+      --replace-fail '(asdf:system-relative-pathname :cl-cef "build/cl-cef-helper")' "#p\"$out/lib/nyxt/cl-cef-helper\"" \
+      --replace-fail '(asdf:system-relative-pathname :cl-cef "build/")' '#p"${cef}/Resources/"' \
+      --replace-fail $'(no-sandbox-p\n    t' $'(no-sandbox-p\n    nil'
   '';
 
-  # don't refresh from git
   makeFlags = [
-    "all"
-    "NYXT_SUBMODULES=false"
+    "CEF_ROOT=${cef}"
+    "OCICL=true"
   ];
+  buildFlags = [ "nyxt" ];
 
-  preFixup = ''
-    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "$LD_LIBRARY_PATH")
-    gappsWrapperArgs+=(--prefix PATH : "${
-      lib.makeBinPath [
-        xdg-utils
-        xclip
-        wl-clipboard
-      ]
-    }")
+  preBuild = ''
+    export HOME="$TMPDIR"
+    export CMAKE_BUILD_PARALLEL_LEVEL="$NIX_BUILD_CORES"
+    # Upstream's 32 GiB heap produces an image too large for the test VM.
+    makeFlagsArray+=("SBCL_FLAGS=--dynamic-space-size 3072")
+
+    # The archive contains duplicate systems and an older Nyxt snapshot.
+    # Expose only the pinned ASD files, using this checkout for Nyxt and NASDF.
+    mkdir systems
+    awk -F', ' '$1 != "nyxt" && $1 != "nasdf" { print $3 }' ocicl.csv |
+      while read -r path; do
+        ln -s "$PWD/ocicl/$path" systems/
+      done
+    ln -s "$PWD/nyxt.asd" "$PWD/libraries/nasdf/nasdf.asd" systems/
+    export CL_SOURCE_REGISTRY="$PWD/systems"
   '';
 
-  # prevent corrupting core in exe
-  dontStrip = true;
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 nyxt "$out/bin/nyxt"
+    install -Dm755 -t "$out/lib/nyxt" ocicl/cl-cef-*/build/{libcl-cef.so,cl-cef-helper} ocicl/cl-clipboard-*/libcl-clipboard.so
+    # Chromium also looks up ICU data relative to libcef.so.
+    ln -s ${cef}/{Release,Resources}/* "$out/lib/nyxt/"
+    install -Dm644 assets/nyxt.desktop -t "$out/share/applications"
+    install -Dm644 assets/nyxt.metainfo.xml -t "$out/share/metainfo"
+    install -Dm644 assets/glyphs/nyxt.svg "$out/share/icons/hicolor/scalable/apps/nyxt.svg"
+    for icon in assets/icons/nyxt_*.png; do
+      size=''${icon##*_}
+      install -Dm644 "$icon" "$out/share/icons/hicolor/''${size%.png}/apps/nyxt.png"
+    done
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --set CL_CEF_LIBRARY "$out/lib/nyxt/libcl-cef.so"
+      --set CL_CLIPBOARD_LIBRARY "$out/lib/nyxt/libcl-clipboard.so"
+      --set LIBGHOSTTY_VT "${libghostty-vt}/lib/libghostty-vt.so.1"
+      --prefix LD_LIBRARY_PATH : "${libraryPath}"
+      --prefix PATH : "${binPath}"
+    )
+  '';
 
-  passthru = {
-    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
-    updateScript = nix-update-script { };
-    tests = { inherit (nixosTests) nyxt; };
+  passthru.tests = {
+    version = testers.testVersion { package = finalAttrs.finalPackage; };
+    inherit (nixosTests) nyxt;
   };
 
   meta = {
-    description = "Infinitely extensible web-browser (with Lisp development files using WebKitGTK platform port)";
+    description = "Extensible web browser written in Common Lisp";
     mainProgram = "nyxt";
-    homepage = "https://nyxt.atlas.engineer";
+    homepage = "https://nyxt-browser.com/";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       lewo
       dariof4
     ];
-    platforms = lib.platforms.all;
+    platforms = [ "x86_64-linux" ];
   };
 })
