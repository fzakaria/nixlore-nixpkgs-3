From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kvantum: init at 0.11.1
Date: Tue, 28 May 2019 23:47:49 +0000
Message-ID: <62179.patch.cb0dcc2ab8b2@nixpkgs.nixlore.dev>
In-Reply-To: <62179@nixpkgs.nixlore.dev>
References: <62179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62179/commits/cb0dcc2ab8b26936657b420e08789279535558ed
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/kvantum/default.nix | 32 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/data/themes/kvantum/default.nix

diff --git a/pkgs/data/themes/kvantum/default.nix b/pkgs/data/themes/kvantum/default.nix
new file mode 100644
index 000000000000..2fe2abeac14b
--- /dev/null
+++ b/pkgs/data/themes/kvantum/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchFromGitHub, cmake, qtbase, qtsvg, qtx11extras, kwindowsystem }:
+
+stdenv.mkDerivation rec {
+  pname = "kvantum";
+  version = "0.11.1";
+
+  src = fetchFromGitHub {
+    owner = "tsujan";
+    repo = pname;
+    rev = "V${version}";
+    sha256 = "14qi8hknx0vyw04rdl4sw5zscjf3cxv80mff32bpvhjc2d1n3ivq";
+  };
+
+  sourceRoot = "source/Kvantum";
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ qtbase qtsvg qtx11extras kwindowsystem ];
+
+  postPatch = ''
+    sed -i -e "s,set(KVANTUM_STYLE_DIR .*/styles/\"),set(KVANTUM_STYLE_DIR \"$qtPluginPrefix/styles/\")," \
+      style/CMakeLists.txt
+  '';
+
+  meta = with stdenv.lib; {
+    description = "SVG-based theme engine for Qt, KDE and LXQt, with an emphasis on elegance, usability and practicality";
+    homepage = https://github.com/tsujan/Kvantum;
+    license = licenses.gpl3;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.romildo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 858b634681ce..f24b04c91b96 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16296,6 +16296,8 @@ in
 
   kochi-substitute-naga10 = callPackage ../data/fonts/kochi-substitute-naga10 {};
 
+  kvantum = libsForQt5.callPackage ../data/themes/kvantum { };
+
   latinmodern-math = callPackage ../data/fonts/lm-math {};
 
   lato = callPackage ../data/fonts/lato {};
