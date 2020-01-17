From: "Hollis Wu" <whyhollis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus-rime: Init at 1.4.0
Date: Fri, 17 Jan 2020 07:47:29 +0000
Message-ID: <77877.patch.9eb7233fae30@nixpkgs.nixlore.dev>
In-Reply-To: <77877@nixpkgs.nixlore.dev>
References: <77877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77877/commits/9eb7233fae3010c73c4229a966a740ad396b1361
X-GitHub-Login: Holi0317
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               | 10 +++
 .../ibus-engines/ibus-rime/default.nix        | 80 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 92 insertions(+)
 create mode 100644 pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6fc68933d244..583294791407 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2914,6 +2914,16 @@
     githubId = 896431;
     name = "Chris Hodapp";
   };
+  holliswu = {
+    name = "Hollis Wu";
+    email = "whyhollis@gmail.com";
+    github = "holi0317";
+    githubId = 6838982;
+    keys = [{
+      longkeyid = "rsa4096/0x93A6D27F21E51CD4";
+      fingerprint = "5EED 66CC 6B4E E911 01C9  2FBD 93A6 D27F 21E5 1CD4";
+    }];
+  };
   hrdinka = {
     email = "c.nix@hrdinka.at";
     github = "hrdinka";
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
new file mode 100644
index 000000000000..66252e1f3a64
--- /dev/null
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
@@ -0,0 +1,80 @@
+{ stdenv
+, fetchFromGitHub
+, wrapGAppsHook
+, gdk-pixbuf
+, pkgconfig
+, cmake
+, librime
+, ibus
+, libnotify
+, brise
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ibus-rime";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "rime";
+    repo = "ibus-rime";
+    rev = version;
+    sha256 = "0zbajz7i18vrqwdyclzywvsjg6qzaih64jhi3pkxp7mbw8jc5vhy";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkgconfig
+    wrapGAppsHook
+  ];
+
+  # FIXME: Replace brise (deprecated) with rime/plum
+  buildInputs = [
+    librime
+    ibus
+    libnotify
+    brise
+    gdk-pixbuf
+  ];
+
+  # cmake cannont automatically find our nonstandard brise install location
+  cmakeFlags = [
+    "-DRIME_DATA_DIR=${brise}/share/rime-data"
+  ];
+
+  # Fix hard-coded paths references on rime-data and icons
+  preBuild = ''
+    sed -i ../rime_config.h -E \
+      -e "s|(IBUS_RIME_SHARED_DATA_DIR).+$|\1 \"${brise}/share/rime-data\"|" \
+      -e "s|(IBUS_RIME_ICONS_DIR).+$|\1 \"$out/share/ibus-rime/icons\"|"
+  '';
+
+  # CMake script does not provide install phrase
+  installPhase = ''
+    install -m 755 -d $out/share/ibus/component
+    install -m 644 -t $out/share/ibus/component/ ${src}/rime.xml
+
+    install -m 755 -d $out/lib/ibus-rime
+    install -m 755 -t $out/lib/ibus-rime/ ibus-engine-rime
+
+    install -m 755 -d $out/share/ibus-rime
+    install -m 755 -d $out/share/ibus-rime/icons
+    install -m 644 -t $out/share/ibus-rime/icons/ ${src}/icons/*.png
+  '';
+
+  # The ibus config rime.xml hard-coded binary path for ibus-engine-rime
+  postFixup = ''
+    sed -i $out/share/ibus/component/rime.xml \
+      -e "s|/usr/lib/ibus-rime|$out/lib/ibus-rime|" \
+      -e "s|/usr/share/ibus-rime|$out/share/ibus-rime|"
+  '';
+
+  meta = with stdenv.lib; {
+    isIbusEngine = true;
+    homepage = https://github.com/rime/ibus-rime;
+    downloadPage = https://github.com/rime/ibus-rime/releases;
+    description = "【中州韻】Rime for Linux/IBus";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ holliswu ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 40e9cd87561b..09e19e0ffe33 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2512,6 +2512,8 @@ in
       protobuf = pkgs.protobuf.overrideDerivation (oldAttrs: { stdenv = clangStdenv; });
     };
 
+    rime = callPackage ../tools/inputmethods/ibus-engines/ibus-rime { };
+
     table = callPackage ../tools/inputmethods/ibus-engines/ibus-table { };
 
     table-chinese = callPackage ../tools/inputmethods/ibus-engines/ibus-table-chinese {
