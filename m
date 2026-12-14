From: "Aleksander Zien" <Aleks@nderZien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wpewebkit: init at 2.54.5
Date: Mon, 14 Dec 2026 13:30:56 +0000
Message-ID: <602322.patch.ff209719e564@nixpkgs.nixlore.dev>
In-Reply-To: <602322@nixpkgs.nixlore.dev>
References: <602322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602322/commits/ff209719e5644feed7c07231e92e9012587c0d00
X-GitHub-Login: m1m3-50
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WebKit port for the WPE Platform API, for applications that composite
web content themselves (headless platform only, media support
disabled).

Based on the packaging by amz-x, carried into this PR with their
consent (NixOS/nixpkgs#602322).

Co-authored-by: amz-x <18249234+amz-x@users.noreply.github.com>
Assisted-by: pi coding agent (primary model: GLM 5.3)
---
 .../wp/wpewebkit/fix-bubblewrap-paths.patch   |  17 ++
 .../wpewebkit/fix-sandbox-etc-symlinks.patch  |  34 +++
 pkgs/by-name/wp/wpewebkit/package.nix         | 209 ++++++++++++++++++
 3 files changed, 260 insertions(+)
 create mode 100644 pkgs/by-name/wp/wpewebkit/fix-bubblewrap-paths.patch
 create mode 100644 pkgs/by-name/wp/wpewebkit/fix-sandbox-etc-symlinks.patch
 create mode 100644 pkgs/by-name/wp/wpewebkit/package.nix

diff --git a/pkgs/by-name/wp/wpewebkit/fix-bubblewrap-paths.patch b/pkgs/by-name/wp/wpewebkit/fix-bubblewrap-paths.patch
new file mode 100644
index 000000000000..9be2d74af1bd
--- /dev/null
+++ b/pkgs/by-name/wp/wpewebkit/fix-bubblewrap-paths.patch
@@ -0,0 +1,17 @@
+diff --git a/Source/WebKit/UIProcess/Launcher/glib/BubblewrapLauncher.cpp b/Source/WebKit/UIProcess/Launcher/glib/BubblewrapLauncher.cpp
+index 0a201fe176..fa3690c12a 100644
+--- a/Source/WebKit/UIProcess/Launcher/glib/BubblewrapLauncher.cpp
++++ b/Source/WebKit/UIProcess/Launcher/glib/BubblewrapLauncher.cpp
+@@ -819,6 +819,12 @@ GRefPtr<GSubprocess> bubblewrapSpawn(GSubprocessLauncher* launcher, const Proces
+         sandboxArgs.append("--unshare-ipc");
+     }
+ 
++    // Nix Directories
++    sandboxArgs.appendVector(Vector<CString>({ "--ro-bind", "@storeDir@", "@storeDir@" }));
++    sandboxArgs.appendVector(Vector<CString>({ "--ro-bind-try", "/run/current-system", "/run/current-system" }));
++    sandboxArgs.appendVector(Vector<CString>({ "--ro-bind-try", "@driverLink@/lib", "@driverLink@/lib" }));
++    sandboxArgs.appendVector(Vector<CString>({ "--ro-bind-try", "@driverLink@/share", "@driverLink@/share" }));
++
+ #if ENABLE(DEVELOPER_MODE)
+     const char* execDirectory = g_getenv("WEBKIT_EXEC_PATH");
+     if (execDirectory) {
diff --git a/pkgs/by-name/wp/wpewebkit/fix-sandbox-etc-symlinks.patch b/pkgs/by-name/wp/wpewebkit/fix-sandbox-etc-symlinks.patch
new file mode 100644
index 000000000000..1a21aee8f4d0
--- /dev/null
+++ b/pkgs/by-name/wp/wpewebkit/fix-sandbox-etc-symlinks.patch
@@ -0,0 +1,34 @@
+--- a/Source/WebKit/UIProcess/Launcher/glib/BubblewrapLauncher.cpp
++++ b/Source/WebKit/UIProcess/Launcher/glib/BubblewrapLauncher.cpp
+@@ -202,6 +202,21 @@
+     }
+ }
+ 
++// A file in /etc that is a symbolic link out of it, to a folder the sandbox does not have
++// (/etc/fonts -> /.host-etc/fonts, in a container with the host's /etc mounted elsewhere),
++// dangles there: /etc and the store are all it binds. Its first target gets what it
++// resolves to.
++static void bindEtcSymlinkTarget(Vector<CString>& args, const char* path)
++{
++    GUniquePtr<char> target(g_file_read_link(path, nullptr));
++    if (!target || !g_path_is_absolute(target.get()) || g_str_has_prefix(target.get(), "/etc/"))
++        return;
++    auto realPath = FileSystem::realPath(String::fromUTF8(path));
++    if (realPath.isEmpty() || realPath == String::fromUTF8(target.get()) || !g_file_test(realPath.utf8().data(), G_FILE_TEST_EXISTS))
++        return;
++    args.appendList<CString>({ "--ro-bind-try", realPath.utf8(), target.get() });
++}
++
+ static void bindIfExists(Vector<CString>& args, const CStringView& path, BindFlags bindFlags = BindFlags::ReadOnly)
+ {
+     const ASCIILiteral bindType = [&] () {
+@@ -906,6 +921,9 @@
+ 
+     bindSymlinksRealPath(sandboxArgs, "/etc/resolv.conf"_s);
+     bindSymlinksRealPath(sandboxArgs, "/etc/localtime"_s);
++    bindEtcSymlinkTarget(sandboxArgs, "/etc/resolv.conf");
++    bindEtcSymlinkTarget(sandboxArgs, "/etc/localtime");
++    bindEtcSymlinkTarget(sandboxArgs, "/etc/fonts");
+ 
+     // xdg-desktop-portal defaults to assuming you are host application with
+     // full permissions unless it can identify you as a snap or flatpak.
diff --git a/pkgs/by-name/wp/wpewebkit/package.nix b/pkgs/by-name/wp/wpewebkit/package.nix
new file mode 100644
index 000000000000..bc56767a8c60
--- /dev/null
+++ b/pkgs/by-name/wp/wpewebkit/package.nix
@@ -0,0 +1,209 @@
+{
+  lib,
+  clangStdenv,
+  fetchurl,
+  replaceVars,
+  addDriverRunpath,
+  perl,
+  python3,
+  ruby,
+  bison,
+  gperf,
+  cmake,
+  ninja,
+  pkg-config,
+  gettext,
+  glib,
+  unifdef,
+  at-spi2-core,
+  bubblewrap,
+  enchant,
+  expat,
+  freetype,
+  fontconfig,
+  harfbuzzFull,
+  icu,
+  lcms2,
+  libavif,
+  libdrm,
+  libepoxy,
+  libgbm,
+  libgcrypt,
+  libgpg-error,
+  libjpeg,
+  libpng,
+  libseccomp,
+  libsoup_3,
+  libtasn1,
+  libwebp,
+  libxkbcommon,
+  libxml2,
+  sqlite,
+  woff2,
+  xdg-dbus-proxy,
+  zlib,
+  testers,
+  directoryListingUpdater,
+}:
+
+# The WPE port of WebKit with the WPE Platform API (wpe-webkit-2.0, wpe-platform-2.0),
+# headless platform only, and without media (GStreamer). This is the WPE backend for
+# applications that composite web content themselves, such as nimbra. A full-featured
+# variant can be provided as an override later.
+clangStdenv.mkDerivation (finalAttrs: {
+  pname = "wpewebkit";
+  version = "2.54.5";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  # https://github.com/NixOS/nixpkgs/issues/153528
+  separateDebugInfo = !clangStdenv.hostPlatform.is32bit;
+
+  src = fetchurl {
+    url = "https://wpewebkit.org/releases/wpewebkit-${finalAttrs.version}.tar.xz";
+    hash = "sha256-+bi60Z0oc6WkM7LWmHcxmtHZEMsQ/OfTXirorEL293w=";
+  };
+
+  patches = [
+    (replaceVars ./fix-bubblewrap-paths.patch {
+      inherit (builtins) storeDir;
+      inherit (addDriverRunpath) driverLink;
+    })
+    # Links in /etc to outside it (/etc/fonts -> /.host-etc/fonts in some containers) dangle
+    # in the web process's sandbox, which binds only /etc and the store: no fonts config.
+    ./fix-sandbox-etc-symlinks.patch
+  ];
+
+  nativeBuildInputs = [
+    bison
+    cmake
+    gettext
+    gperf
+    ninja
+    perl
+    perl.pkgs.FileCopyRecursive
+    pkg-config
+    python3
+    ruby
+    glib # for gdbus-codegen
+    unifdef
+  ];
+
+  buildInputs = [
+    at-spi2-core
+    enchant
+    expat
+    fontconfig
+    freetype
+    harfbuzzFull
+    icu
+    lcms2
+    libavif
+    libdrm
+    libepoxy
+    libgbm
+    libgcrypt
+    libgpg-error
+    libjpeg
+    libpng
+    libseccomp
+    libtasn1
+    libwebp
+    libxkbcommon
+    libxml2
+    sqlite
+    woff2
+    zlib
+  ];
+
+  propagatedBuildInputs = [
+    glib
+    libsoup_3
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "PORT" "WPE")
+
+    # Headless platform only: applications composite the rendered content themselves.
+    (lib.cmakeBool "ENABLE_WPE_PLATFORM" true)
+    (lib.cmakeBool "ENABLE_WPE_PLATFORM_HEADLESS" true)
+    (lib.cmakeBool "ENABLE_WPE_PLATFORM_DRM" false)
+    (lib.cmakeBool "ENABLE_WPE_PLATFORM_WAYLAND" false)
+    (lib.cmakeBool "ENABLE_WPE_LEGACY_API" false)
+    (lib.cmakeBool "ENABLE_WPE_QT_API" false)
+    (lib.cmakeBool "ENABLE_WPE_1_1_API" false)
+    (lib.cmakeBool "USE_GBM" true)
+    (lib.cmakeBool "USE_LIBDRM" true)
+
+    (lib.cmakeBool "ENABLE_SPELLCHECK" true)
+    (lib.cmakeBool "USE_ATK" true)
+    (lib.cmakeBool "USE_AVIF" true)
+    (lib.cmakeBool "USE_WOFF2" true)
+    (lib.cmakeBool "USE_LCMS" true)
+
+    # No GStreamer: media playback is not needed by the headless backend.
+    (lib.cmakeBool "USE_GSTREAMER" false)
+    (lib.cmakeBool "ENABLE_VIDEO" false)
+    (lib.cmakeBool "ENABLE_WEB_AUDIO" false)
+    (lib.cmakeBool "ENABLE_MEDIA_STREAM" false)
+    (lib.cmakeBool "ENABLE_MEDIA_RECORDER" false)
+    (lib.cmakeBool "ENABLE_WEB_RTC" false)
+    (lib.cmakeBool "ENABLE_WEB_CODECS" false)
+    (lib.cmakeBool "ENABLE_ENCRYPTED_MEDIA" false)
+    (lib.cmakeBool "ENABLE_SPEECH_SYNTHESIS" false)
+    (lib.cmakeBool "USE_FLITE" false)
+
+    (lib.cmakeBool "ENABLE_GAMEPAD" false)
+    (lib.cmakeBool "ENABLE_WEBDRIVER" false)
+    (lib.cmakeBool "ENABLE_PDFJS" false)
+    (lib.cmakeBool "ENABLE_XSLT" false)
+    (lib.cmakeBool "ENABLE_MINIBROWSER" false)
+    (lib.cmakeBool "ENABLE_COG" false)
+    (lib.cmakeBool "ENABLE_DOCUMENTATION" false)
+    (lib.cmakeBool "ENABLE_INTROSPECTION" false)
+    (lib.cmakeBool "ENABLE_JOURNALD_LOG" false)
+    (lib.cmakeBool "ENABLE_API_TESTS" false)
+    (lib.cmakeBool "USE_JPEGXL" false)
+    (lib.cmakeBool "USE_LIBHYPHEN" false)
+    (lib.cmakeBool "USE_LIBBACKTRACE" false)
+    (lib.cmakeBool "USE_SYSPROF_CAPTURE" false)
+
+    (lib.cmakeBool "ENABLE_BUBBLEWRAP_SANDBOX" true)
+    (lib.cmakeFeature "BWRAP_EXECUTABLE" (lib.getExe bubblewrap))
+    (lib.cmakeFeature "DBUS_PROXY_EXECUTABLE" (lib.getExe xdg-dbus-proxy))
+  ];
+
+  postPatch = ''
+    patchShebangs .
+  '';
+
+  requiredSystemFeatures = [ "big-parallel" ];
+
+  passthru = {
+    # Intentional: the package ships .pc files, so test pkg-config resolution.
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    updateScript = directoryListingUpdater { };
+  };
+
+  meta = {
+    description = "Web content rendering engine, WPE port with the WPE Platform API";
+    homepage = "https://wpewebkit.org";
+    license = lib.licenses.bsd2;
+    pkgConfigModules = [
+      "wpe-webkit-2.0"
+      "wpe-platform-2.0"
+      "wpe-platform-headless-2.0"
+    ];
+    maintainers = with lib.maintainers; [
+      m1m3-50
+      amz-x
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
