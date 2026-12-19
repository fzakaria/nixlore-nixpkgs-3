From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rtl-sdr-librtlsdr: migrate to by-name, rev to tag, use finalAttrs, use strictDeps and structuredAttrs
Date: Sat, 19 Dec 2026 15:25:44 +0000
Message-ID: <604705.patch.66f1c6a3b380@nixpkgs.nixlore.dev>
In-Reply-To: <604705@nixpkgs.nixlore.dev>
References: <604705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604705/commits/66f1c6a3b3808f5dc6ffc351f394c1e83ec5bc69
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/rtl-sdr/default.nix   | 19 ------
 pkgs/by-name/rt/rtl-sdr-librtlsdr/package.nix | 68 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 68 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/by-name/rt/rtl-sdr-librtlsdr/package.nix

diff --git a/pkgs/applications/radio/rtl-sdr/default.nix b/pkgs/applications/radio/rtl-sdr/default.nix
index 0b5b550cb4e9..e8fee82c5a89 100644
--- a/pkgs/applications/radio/rtl-sdr/default.nix
+++ b/pkgs/applications/radio/rtl-sdr/default.nix
@@ -78,25 +78,6 @@ in
     };
   };
 
-  rtl-sdr-librtlsdr = generic rec {
-    pname = "rtl-sdr-librtlsdr";
-    version = "0.9.0";
-
-    src = fetchFromGitHub {
-      owner = "librtlsdr";
-      repo = "librtlsdr";
-      rev = "v${version}";
-      hash = "sha256-I1rbywQ0ZBw26wZdtMBkfpj7+kv09XKrrcoDuhIkRmw=";
-    };
-    meta = {
-      longDescription = ''
-        Fork of the rtl-sdr library by the Osmocom project. A list of differences
-        can be found here: https://github.com/librtlsdr/librtlsdr/blob/master/README_improvements.md
-      '';
-      homepage = "https://github.com/librtlsdr/librtlsdr";
-    };
-  };
-
   rtl-sdr-blog = generic rec {
     pname = "rtl-sdr-blog";
     version = "1.3.5";
diff --git a/pkgs/by-name/rt/rtl-sdr-librtlsdr/package.nix b/pkgs/by-name/rt/rtl-sdr-librtlsdr/package.nix
new file mode 100644
index 000000000000..9edc9c86cd7f
--- /dev/null
+++ b/pkgs/by-name/rt/rtl-sdr-librtlsdr/package.nix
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
+  pname = "rtl-sdr-librtlsdr";
+  version = "0.9.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "librtlsdr";
+    repo = "librtlsdr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-I1rbywQ0ZBw26wZdtMBkfpj7+kv09XKrrcoDuhIkRmw=";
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
+      can be found here: https://github.com/librtlsdr/librtlsdr/blob/master/README_improvements.md
+    '';
+    homepage = "https://github.com/librtlsdr/librtlsdr";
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
index 399c3cb87b32..98b6cd66752f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8282,7 +8282,6 @@ with pkgs;
   foks-server = foks.server;
 
   inherit (callPackages ../applications/radio/rtl-sdr { })
-    rtl-sdr-librtlsdr
     rtl-sdr-osmocom
     rtl-sdr-blog
     ;
