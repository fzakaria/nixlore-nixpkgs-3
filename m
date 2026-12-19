From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rtl-sdr-blog: migrate to by-name, rev to tag, use finalAttrs, use strictDeps and structuredAttrs
Date: Sat, 19 Dec 2026 15:25:46 +0000
Message-ID: <604705.patch.9d4df185273f@nixpkgs.nixlore.dev>
In-Reply-To: <604705@nixpkgs.nixlore.dev>
References: <604705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604705/commits/9d4df185273ff16763694fa434b846c33a6cdf56
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/rtl-sdr/default.nix | 83 ---------------------
 pkgs/by-name/rt/rtl-sdr-blog/package.nix    | 68 +++++++++++++++++
 pkgs/top-level/all-packages.nix             |  4 -
 3 files changed, 68 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/applications/radio/rtl-sdr/default.nix
 create mode 100644 pkgs/by-name/rt/rtl-sdr-blog/package.nix

diff --git a/pkgs/applications/radio/rtl-sdr/default.nix b/pkgs/applications/radio/rtl-sdr/default.nix
deleted file mode 100644
index 7c084e6dbc08..000000000000
--- a/pkgs/applications/radio/rtl-sdr/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitea,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  libusb1,
-}:
-let
-  generic =
-    {
-      version,
-      pname,
-      src,
-      meta,
-    }:
-    stdenv.mkDerivation {
-      inherit version pname src;
-
-      outputs = [
-        "out"
-        "dev"
-      ];
-
-      nativeBuildInputs = [
-        pkg-config
-        cmake
-      ];
-
-      propagatedBuildInputs = [ libusb1 ];
-
-      cmakeFlags = lib.optionals stdenv.hostPlatform.isLinux [
-        "-DINSTALL_UDEV_RULES=ON"
-        "-DWITH_RPC=ON"
-      ];
-
-      doInstallCheck = true;
-
-      postPatch = ''
-        substituteInPlace CMakeLists.txt \
-          --replace '/etc/udev/rules.d' "$out/etc/udev/rules.d" \
-          --replace "VERSION_INFO_PATCH_VERSION git" "VERSION_INFO_PATCH_VERSION ${lib.versions.patch version}"
-
-        substituteInPlace rtl-sdr.rules \
-          --replace 'MODE:="0666"' 'ENV{ID_SOFTWARE_RADIO}="1", MODE="0660", GROUP="plugdev"'
-      '';
-
-      meta = {
-        inherit (meta) longDescription homepage;
-        description = "Software to turn the RTL2832U into a SDR receiver";
-        license = lib.licenses.gpl2Plus;
-        maintainers = with lib.maintainers; [
-          bjornfor
-          skovati
-          Tungsten842
-        ];
-        platforms = lib.platforms.unix;
-        mainProgram = "rtl_sdr";
-      };
-    };
-in
-{
-  rtl-sdr-blog = generic rec {
-    pname = "rtl-sdr-blog";
-    version = "1.3.5";
-
-    src = fetchFromGitHub {
-      owner = "rtlsdrblog";
-      repo = "rtl-sdr-blog";
-      rev = version;
-      hash = "sha256-7FpT+BoQ2U8KiKwX4NfEwrO3lMBti7RX8uKtT5dFH8M=";
-    };
-    meta = {
-      longDescription = ''
-        Fork of the rtl-sdr library by the Osmocom project. A list of differences
-        can be found here: https://github.com/rtlsdrblog/rtl-sdr-blog/blob/master/README
-      '';
-      homepage = "https://github.com/rtlsdrblog/rtl-sdr-blog";
-    };
-  };
-
-}
diff --git a/pkgs/by-name/rt/rtl-sdr-blog/package.nix b/pkgs/by-name/rt/rtl-sdr-blog/package.nix
new file mode 100644
index 000000000000..612c92eba20a
--- /dev/null
+++ b/pkgs/by-name/rt/rtl-sdr-blog/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  libusb1,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rtl-sdr-blog";
+  version = "1.3.5";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rtlsdrblog";
+    repo = "rtl-sdr-blog";
+    tag = finalAttrs.version;
+    hash = "sha256-7FpT+BoQ2U8KiKwX4NfEwrO3lMBti7RX8uKtT5dFH8M=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+  ];
+
+  propagatedBuildInputs = [ libusb1 ];
+
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isLinux [
+    "-DINSTALL_UDEV_RULES=ON"
+    "-DWITH_RPC=ON"
+  ];
+
+  doInstallCheck = true;
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace '/etc/udev/rules.d' "$out/etc/udev/rules.d" \
+      --replace "VERSION_INFO_PATCH_VERSION git" "VERSION_INFO_PATCH_VERSION ${lib.versions.patch finalAttrs.version}"
+
+    substituteInPlace rtl-sdr.rules \
+      --replace 'MODE:="0666"' 'ENV{ID_SOFTWARE_RADIO}="1", MODE="0660", GROUP="plugdev"'
+  '';
+
+  meta = {
+    longDescription = ''
+      Fork of the rtl-sdr library by the Osmocom project. A list of differences
+      can be found here: https://github.com/rtlsdrblog/rtl-sdr-blog/blob/master/README
+    '';
+    homepage = "https://github.com/rtlsdrblog/rtl-sdr-blog";
+    description = "Software to turn the RTL2832U into a SDR receiver";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      bjornfor
+      skovati
+      Tungsten842
+    ];
+    platforms = lib.platforms.unix;
+    mainProgram = "rtl_sdr";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7d29485b5421..14872ec6bc14 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8281,10 +8281,6 @@ with pkgs;
 
   foks-server = foks.server;
 
-  inherit (callPackages ../applications/radio/rtl-sdr { })
-    rtl-sdr-blog
-    ;
-
   rtl-sdr = rtl-sdr-blog;
 
   rusty-psn-gui = rusty-psn.override { withGui = true; };
