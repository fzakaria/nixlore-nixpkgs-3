From: "kiloreux" <kiloreux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libquvi-scripts init at 0.9.2
Date: Thu, 17 Aug 2017 11:53:22 +0000
Message-ID: <28337.patch.de1cf64b3e98@nixpkgs.nixlore.dev>
In-Reply-To: <28337@nixpkgs.nixlore.dev>
References: <28337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28337/commits/de1cf64b3e9886792c21969110d378b02a4dcdc2
X-GitHub-Login: kiloreux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libquvi-scripts/default.nix     | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/libraries/libquvi-scripts/default.nix

diff --git a/pkgs/development/libraries/libquvi-scripts/default.nix b/pkgs/development/libraries/libquvi-scripts/default.nix
new file mode 100644
index 000000000000..725c0b9330be
--- /dev/null
+++ b/pkgs/development/libraries/libquvi-scripts/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, lib, fetchurl, fetchgit, pkgconfig, lua5_1, libproxy, curl, glib, libgcrypt }:
+
+let
+    version = "0.9.2";
+in
+stdenv.mkDerivation rec {
+  name = "libquvi-${version}";
+  src = fetchgit {
+      url = "https://github.com/mogaal/libquvi-scripts";
+      rev = "c23ed0406f54831f9d6e242cc80948d173da0eea";
+      sha256 = "0cki6cl5vaspcx51jx55fmy40rsrkdk308fifqix3rszv2x67bpx";
+  };
+  enableParallelBuilding = true;
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ lua5_1 libproxy curl libgcrypt glib];
+
+  meta = {
+    homepage = http://quvi.sourceforge.net/;
+    description = "A selection of Lua scripts that libquvi calls upon to parse the properties for a media URL.";
+    license = stdenv.lib.licenses.agpl3Plus;
+    maintainers = [ stdenv.lib.maintainers.kiloreux ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 896dc4e8e5e2..00863091a92a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9998,6 +9998,8 @@ with pkgs;
       libva = libva-full; # also wants libva-x11
     };
 
+    libquvi-scripts = callPackage ../development/libraries/libquvi-scripts { };
+
     kpmcore = callPackage ../development/libraries/kpmcore { };
 
     mlt = callPackage ../development/libraries/mlt/qt-5.nix {
