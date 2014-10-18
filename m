From: "Krzysztof Starecki" <krzysztof@starecki.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add spatialite-tools and its missing dependency (readosm)
Date: Sat, 18 Oct 2014 19:14:33 +0000
Message-ID: <4585.patch.c5fdb3a39481@nixpkgs.nixlore.dev>
In-Reply-To: <4585@nixpkgs.nixlore.dev>
References: <4585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4585/commits/c5fdb3a3948188aaa3d34a90c13801ef321f84a5
X-GitHub-Login: przester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/readosm/default.nix | 22 +++++++++++++++++++
 .../libraries/spatialite-tools/default.nix    | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++++
 3 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/libraries/readosm/default.nix
 create mode 100644 pkgs/development/libraries/spatialite-tools/default.nix

diff --git a/pkgs/development/libraries/readosm/default.nix b/pkgs/development/libraries/readosm/default.nix
new file mode 100644
index 000000000000..c1393fcaa34d
--- /dev/null
+++ b/pkgs/development/libraries/readosm/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchurl, expat, zlib, geos, libspatialite }:
+
+stdenv.mkDerivation rec {
+  name = "readosm-1.0.0b";
+
+  src = fetchurl {
+    url = "http://www.gaia-gis.it/gaia-sins/readosm-sources/${name}.tar.gz";
+    sha256 = "042pv31smc7l6y111rvp0hza5sw86wa8ldg2jyq78xgwzcbhszpd";
+  };
+
+  buildInputs = [ expat zlib geos libspatialite ];
+
+  configureFlags = "--disable-freexl";
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "An open source library to extract valid data from within an Open Street Map input file";
+    homepage = https://www.gaia-gis.it/fossil/readosm;
+    license = [ "GPLv2+" "LGPLv2+" "MPL1.1" ];
+  };
+}
diff --git a/pkgs/development/libraries/spatialite-tools/default.nix b/pkgs/development/libraries/spatialite-tools/default.nix
new file mode 100644
index 000000000000..45756b79fd5f
--- /dev/null
+++ b/pkgs/development/libraries/spatialite-tools/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchurl, pkgconfig, sqlite, expat, zlib, proj, geos, libspatialite, readosm }:
+
+stdenv.mkDerivation rec {
+  name = "spatialite-tools-4.1.1";
+
+  src = fetchurl {
+    url = "http://www.gaia-gis.it/gaia-sins/spatialite-tools-sources/${name}.tar.gz";
+    sha256 = "14aqmhvab63ydbb82fglsbig7jw1wmci8jjvci07aavdhvh1pyrv";
+  };
+
+  buildInputs = [ pkgconfig sqlite expat zlib proj geos libspatialite readosm ];
+
+  configureFlags = "--disable-freexl";
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "A complete sqlite3-compatible CLI front-end for libspatialite";
+    homepage = https://www.gaia-gis.it/fossil/spatialite-tools;
+    license = [ "GPLv2+" "LGPLv2+" "MPL1.1" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c1bdc5cba99..2bbb8f84eca3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6473,6 +6473,8 @@ let
 
   readline63 = callPackage ../development/libraries/readline/6.3.nix { };
 
+  readosm = callPackage ../development/libraries/readosm { };
+
   librdf_raptor = callPackage ../development/libraries/librdf/raptor.nix { };
 
   librdf_raptor2 = callPackage ../development/libraries/librdf/raptor2.nix { };
@@ -6596,6 +6598,8 @@ let
 
   spandsp = callPackage ../development/libraries/spandsp {};
 
+  spatialite_tools = callPackage ../development/libraries/spatialite-tools { };
+
   speechd = callPackage ../development/libraries/speechd { };
 
   speech_tools = callPackage ../development/libraries/speech-tools {};
