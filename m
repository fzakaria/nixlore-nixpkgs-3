From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rtl-sdr-osmocom: migrate to by-name, rev to tag, use finalAttrs, use strictDeps and structuredAttrs
Date: Sat, 19 Dec 2026 15:25:45 +0000
Message-ID: <604705.patch.5688a603ac7c@nixpkgs.nixlore.dev>
In-Reply-To: <604705@nixpkgs.nixlore.dev>
References: <604705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604705/commits/5688a603ac7c29d3e80022abd5bc8847515a2686
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/rtl-sdr/default.nix | 17 ------
 pkgs/by-name/rt/rtl-sdr-osmocom/package.nix | 66 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  1 -
 3 files changed, 66 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/by-name/rt/rtl-sdr-osmocom/package.nix

diff --git a/pkgs/applications/radio/rtl-sdr/default.nix b/pkgs/applications/radio/rtl-sdr/default.nix
index e8fee82c5a89..7c084e6dbc08 100644
--- a/pkgs/applications/radio/rtl-sdr/default.nix
+++ b/pkgs/applications/radio/rtl-sdr/default.nix
@@ -61,23 +61,6 @@ let
     };
 in
 {
-  rtl-sdr-osmocom = generic rec {
-    pname = "rtl-sdr-osmocom";
-    version = "2.0.1";
-
-    src = fetchFromGitea {
-      domain = "gitea.osmocom.org";
-      owner = "sdr";
-      repo = "rtl-sdr";
-      rev = "v${version}";
-      hash = "sha256-+RYSCn+wAkb9e7NRI5kLY8a6OXtJu7QcSUht1R6wDX0=";
-    };
-    meta = {
-      longDescription = "Rtl-sdr library by the Osmocom project";
-      homepage = "https://gitea.osmocom.org/sdr/rtl-sdr";
-    };
-  };
-
   rtl-sdr-blog = generic rec {
     pname = "rtl-sdr-blog";
     version = "1.3.5";
diff --git a/pkgs/by-name/rt/rtl-sdr-osmocom/package.nix b/pkgs/by-name/rt/rtl-sdr-osmocom/package.nix
new file mode 100644
index 000000000000..708ff0051787
--- /dev/null
+++ b/pkgs/by-name/rt/rtl-sdr-osmocom/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  cmake,
+  pkg-config,
+  libusb1,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rtl-sdr-osmocom";
+  version = "2.0.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitea {
+    domain = "gitea.osmocom.org";
+    owner = "sdr";
+    repo = "rtl-sdr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+RYSCn+wAkb9e7NRI5kLY8a6OXtJu7QcSUht1R6wDX0=";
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
+    longDescription = "Rtl-sdr library by the Osmocom project";
+    homepage = "https://gitea.osmocom.org/sdr/rtl-sdr";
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
index 98b6cd66752f..7d29485b5421 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8282,7 +8282,6 @@ with pkgs;
   foks-server = foks.server;
 
   inherit (callPackages ../applications/radio/rtl-sdr { })
-    rtl-sdr-osmocom
     rtl-sdr-blog
     ;
 
