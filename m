From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libva-minimal: migrate to by-name
Date: Sat, 28 Nov 2026 15:03:50 +0000
Message-ID: <594598.patch.be93c2c381b0@nixpkgs.nixlore.dev>
In-Reply-To: <594598@nixpkgs.nixlore.dev>
References: <594598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594598/commits/be93c2c381b0fd1d6b4d868a8ea78ebcd9aa6cfd
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libva-minimal/package.nix    | 124 +++++++++++++++++++
 pkgs/development/libraries/libva/default.nix | 124 -------------------
 pkgs/top-level/all-packages.nix              |   1 -
 3 files changed, 124 insertions(+), 125 deletions(-)
 create mode 100644 pkgs/by-name/li/libva-minimal/package.nix
 delete mode 100644 pkgs/development/libraries/libva/default.nix

diff --git a/pkgs/by-name/li/libva-minimal/package.nix b/pkgs/by-name/li/libva-minimal/package.nix
new file mode 100644
index 000000000000..c0d4291e0355
--- /dev/null
+++ b/pkgs/by-name/li/libva-minimal/package.nix
@@ -0,0 +1,124 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  meson,
+  pkg-config,
+  ninja,
+  wayland-scanner,
+  libdrm,
+  minimal ? true,
+  libx11,
+  libxcb,
+  libxext,
+  libxfixes,
+  wayland,
+  libffi,
+  libGL,
+  mesa,
+  # for passthru.tests
+  intel-compute-runtime,
+  intel-media-driver,
+  mpv,
+  intel-vaapi-driver,
+  vlc,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libva" + lib.optionalString minimal "-minimal";
+  version = "2.24.1";
+
+  src = fetchFromGitHub {
+    owner = "intel";
+    repo = "libva";
+    rev = finalAttrs.version;
+    hash = "sha256-kgFvqyUlBZApc8D2i3BX6bHkUVNon5bL4asZ9myhQEM=";
+  };
+
+  outputs = [
+    "dev"
+    "out"
+  ];
+
+  depsBuildBuild = [ pkg-config ];
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+  ]
+  ++ lib.optional (!minimal) wayland-scanner;
+
+  buildInputs = [
+    libdrm
+  ]
+  ++ lib.optionals (!minimal) [
+    libx11
+    libxcb
+    libxext
+    libxfixes
+    wayland
+    libffi
+    libGL
+  ];
+
+  strictDeps = true;
+
+  mesonFlags = lib.optionals stdenv.hostPlatform.isLinux [
+    # Add FHS and Debian paths for non-NixOS applications
+    "-Ddriverdir=${mesa.driverLink}/lib/dri:/usr/lib/dri:/usr/lib32/dri:/usr/lib/x86_64-linux-gnu/dri:/usr/lib/i386-linux-gnu/dri"
+  ];
+
+  env =
+    lib.optionalAttrs (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17")
+      {
+        NIX_LDFLAGS = "--undefined-version";
+      }
+    // lib.optionalAttrs (stdenv.targetPlatform.useLLVM or false) {
+      NIX_CFLAGS_COMPILE = "-DHAVE_SECURE_GETENV";
+    };
+
+  passthru.tests = {
+    # other drivers depending on libva and selected application users.
+    # Please get a confirmation from the maintainer before adding more applications.
+    inherit
+      intel-compute-runtime
+      intel-media-driver
+      intel-vaapi-driver
+      mpv
+      vlc
+      ;
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Implementation for VA-API (Video Acceleration API)";
+    longDescription = ''
+      VA-API is an open-source library and API specification, which provides
+      access to graphics hardware acceleration capabilities for video
+      processing. It consists of a main library (this package) and
+      driver-specific acceleration backends for each supported hardware vendor.
+    '';
+    homepage = "https://01.org/linuxmedia/vaapi";
+    changelog = "https://raw.githubusercontent.com/intel/libva/${finalAttrs.version}/NEWS";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    pkgConfigModules = [
+      "libva"
+      "libva-drm"
+    ]
+    ++ lib.optionals (!minimal) [
+      "libva-glx"
+      "libva-wayland"
+      "libva-x11"
+    ];
+    platforms = lib.platforms.unix;
+    badPlatforms = [
+      # Mandatory libva shared library.
+      lib.systems.inspect.platformPatterns.isStatic
+    ];
+  };
+})
diff --git a/pkgs/development/libraries/libva/default.nix b/pkgs/development/libraries/libva/default.nix
deleted file mode 100644
index ffeed593b72a..000000000000
--- a/pkgs/development/libraries/libva/default.nix
+++ /dev/null
@@ -1,124 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  meson,
-  pkg-config,
-  ninja,
-  wayland-scanner,
-  libdrm,
-  minimal ? false,
-  libx11,
-  libxcb,
-  libxext,
-  libxfixes,
-  wayland,
-  libffi,
-  libGL,
-  mesa,
-  # for passthru.tests
-  intel-compute-runtime,
-  intel-media-driver,
-  mpv,
-  intel-vaapi-driver,
-  vlc,
-  testers,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libva" + lib.optionalString minimal "-minimal";
-  version = "2.24.1";
-
-  src = fetchFromGitHub {
-    owner = "intel";
-    repo = "libva";
-    rev = finalAttrs.version;
-    hash = "sha256-kgFvqyUlBZApc8D2i3BX6bHkUVNon5bL4asZ9myhQEM=";
-  };
-
-  outputs = [
-    "dev"
-    "out"
-  ];
-
-  depsBuildBuild = [ pkg-config ];
-
-  nativeBuildInputs = [
-    meson
-    pkg-config
-    ninja
-  ]
-  ++ lib.optional (!minimal) wayland-scanner;
-
-  buildInputs = [
-    libdrm
-  ]
-  ++ lib.optionals (!minimal) [
-    libx11
-    libxcb
-    libxext
-    libxfixes
-    wayland
-    libffi
-    libGL
-  ];
-
-  strictDeps = true;
-
-  mesonFlags = lib.optionals stdenv.hostPlatform.isLinux [
-    # Add FHS and Debian paths for non-NixOS applications
-    "-Ddriverdir=${mesa.driverLink}/lib/dri:/usr/lib/dri:/usr/lib32/dri:/usr/lib/x86_64-linux-gnu/dri:/usr/lib/i386-linux-gnu/dri"
-  ];
-
-  env =
-    lib.optionalAttrs (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17")
-      {
-        NIX_LDFLAGS = "--undefined-version";
-      }
-    // lib.optionalAttrs (stdenv.targetPlatform.useLLVM or false) {
-      NIX_CFLAGS_COMPILE = "-DHAVE_SECURE_GETENV";
-    };
-
-  passthru.tests = {
-    # other drivers depending on libva and selected application users.
-    # Please get a confirmation from the maintainer before adding more applications.
-    inherit
-      intel-compute-runtime
-      intel-media-driver
-      intel-vaapi-driver
-      mpv
-      vlc
-      ;
-    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-  };
-
-  __structuredAttrs = true;
-
-  meta = {
-    description = "Implementation for VA-API (Video Acceleration API)";
-    longDescription = ''
-      VA-API is an open-source library and API specification, which provides
-      access to graphics hardware acceleration capabilities for video
-      processing. It consists of a main library (this package) and
-      driver-specific acceleration backends for each supported hardware vendor.
-    '';
-    homepage = "https://01.org/linuxmedia/vaapi";
-    changelog = "https://raw.githubusercontent.com/intel/libva/${finalAttrs.version}/NEWS";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ SuperSandro2000 ];
-    pkgConfigModules = [
-      "libva"
-      "libva-drm"
-    ]
-    ++ lib.optionals (!minimal) [
-      "libva-glx"
-      "libva-wayland"
-      "libva-x11"
-    ];
-    platforms = lib.platforms.unix;
-    badPlatforms = [
-      # Mandatory libva shared library.
-      lib.systems.inspect.platformPatterns.isStatic
-    ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2513ea78bce9..290ac44312c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5549,7 +5549,6 @@ with pkgs;
     }
   );
 
-  libva-minimal = callPackage ../development/libraries/libva { minimal = true; };
   libva = libva-minimal.override { minimal = false; };
   libwpd = callPackage ../development/libraries/libwpd { };
 
