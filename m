From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wxwidgets_3_4: init at 3.4.0
Date: Sun, 13 Dec 2026 22:59:06 +0000
Message-ID: <602109.patch.3f70558eed1f@nixpkgs.nixlore.dev>
In-Reply-To: <602109@nixpkgs.nixlore.dev>
References: <602109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602109/commits/3f70558eed1f5d6e3e6080fa6f3663027d546c8c
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wx/wxwidgets_3_4/package.nix | 158 ++++++++++++++++++++++
 1 file changed, 158 insertions(+)
 create mode 100644 pkgs/by-name/wx/wxwidgets_3_4/package.nix

diff --git a/pkgs/by-name/wx/wxwidgets_3_4/package.nix b/pkgs/by-name/wx/wxwidgets_3_4/package.nix
new file mode 100644
index 000000000000..64c0a9b5bdf2
--- /dev/null
+++ b/pkgs/by-name/wx/wxwidgets_3_4/package.nix
@@ -0,0 +1,158 @@
+{
+  lib,
+  stdenv,
+  curl,
+  expat,
+  fetchFromGitHub,
+  gspell,
+  gst_all_1,
+  gtk3,
+  libGL,
+  libsm,
+  libxinerama,
+  libxtst,
+  libxxf86vm,
+  libnotify,
+  libpng,
+  libsecret,
+  libtiff,
+  libjpeg_turbo,
+  libxkbcommon,
+  zlib,
+  pcre2,
+  pkg-config,
+  xorgproto,
+  compat30 ? false,
+  compat32 ? true,
+  withMesa ? !stdenv.hostPlatform.isDarwin,
+  withWebKit ? true,
+  withEGL ? true,
+  withPrivateFonts ? false,
+  webkitgtk_4_1,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wxwidgets";
+  version = "3.4.0";
+
+  src = fetchFromGitHub {
+    owner = "wxWidgets";
+    repo = "wxWidgets";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-dfyxNDNNTbur6CuRBITw+G+wzBluZueVfx7Z94NEMU4=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    gst_all_1.gst-plugins-base
+    gst_all_1.gstreamer
+    libpng
+    libtiff
+    libjpeg_turbo
+    zlib
+    pcre2
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    curl
+    gspell # wxTextCtrl spell checking
+    gtk3
+    libsm
+    libxinerama
+    libxtst
+    libxxf86vm
+    libnotify # wxNotificationMessage backend
+    libsecret # wxSecretStore backend
+    libxkbcommon # proper key codes in key events
+    xorgproto
+  ]
+  ++ lib.optional (withWebKit && stdenv.hostPlatform.isLinux) webkitgtk_4_1
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    expat
+  ];
+
+  configureFlags = [
+    "--disable-precomp-headers"
+    # This is the default option, but be explicit
+    "--disable-monolithic"
+    "--enable-mediactrl"
+    "--with-nanosvg"
+    "--disable-rpath"
+    "--enable-repro-build"
+    "--enable-webrequest"
+    (if compat30 then "--enable-compat30" else "--disable-compat30")
+    (if compat32 then "--enable-compat32" else "--disable-compat32")
+  ]
+  ++ lib.optional withMesa "--with-opengl"
+  ++ lib.optional (!withEGL) "--disable-glcanvasegl"
+  ++ lib.optional withPrivateFonts "--enable-privatefonts"
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "--with-macosx-version-min=${stdenv.hostPlatform.darwinMinVersion}"
+    "--with-osx_cocoa"
+    "--with-libiconv"
+    "--with-urlsession" # for wxWebRequest
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    "--with-libcurl" # for wxWebRequest
+  ]
+  ++ lib.optionals withWebKit [
+    "--enable-webview"
+    "--enable-webviewwebkit"
+  ];
+
+  env = lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
+    SEARCH_LIB = toString [
+      "${libGL.out}/lib"
+    ];
+  };
+
+  postInstall = "
+    pushd $out/include
+    ln -s wx-*/* .
+    popd
+  ";
+
+  enableParallelBuilding = true;
+
+  passthru = {
+    inherit
+      compat30
+      compat32
+      withEGL
+      withPrivateFonts
+      ;
+  };
+
+  # wx-config runs on the build platform
+  postFixup = ''
+    patchShebangs --build $out/lib/wx/config
+  '';
+
+  meta = {
+    homepage = "https://www.wxwidgets.org/";
+    description = "Cross-Platform C++ GUI Library";
+    longDescription = ''
+      wxWidgets gives you a single, easy-to-use API for writing GUI applications
+      on multiple platforms that still utilize the native platform's controls
+      and utilities. Link with the appropriate library for your platform and
+      compiler, and your application will adopt the look and feel appropriate to
+      that platform. On top of great GUI functionality, wxWidgets gives you:
+      online help, network programming, streams, clipboard and drag and drop,
+      multithreading, image loading and saving in a variety of popular formats,
+      database support, HTML viewing and printing, and much more.
+    '';
+    license = with lib.licenses; [
+      lgpl2Plus
+      wxWindowsException31
+    ];
+    maintainers = with lib.maintainers; [
+      fliegendewurst
+      wegank
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
