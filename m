From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/35] soapybladerf: Move from misc to radio
Date: Sat, 09 Feb 2019 15:13:25 +0000
Message-ID: <55483.patch.b384e3d4745c@nixpkgs.nixlore.dev>
In-Reply-To: <55483@nixpkgs.nixlore.dev>
References: <55483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55483/commits/b384e3d4745cbd0f5cbecde6301467f8e1ddfabb
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/soapybladerf/default.nix             | 31 -------------------
 .../radio/soapybladerf/default.nix            | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 32 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/applications/misc/soapybladerf/default.nix
 create mode 100644 pkgs/applications/radio/soapybladerf/default.nix

diff --git a/pkgs/applications/misc/soapybladerf/default.nix b/pkgs/applications/misc/soapybladerf/default.nix
deleted file mode 100644
index bab829e05e3a..000000000000
--- a/pkgs/applications/misc/soapybladerf/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv, fetchFromGitHub, cmake, pkgconfig
-, libbladeRF, soapysdr
-} :
-
-let
-  version = "0.4.0";
-
-in stdenv.mkDerivation {
-  name = "soapybladerf-${version}";
-
-  src = fetchFromGitHub {
-    owner = "pothosware";
-    repo = "SoapyBladeRF";
-    rev = "soapy-bladerf-${version}";
-    sha256 = "1gf1azfydw033nlg2bgs9cbsbp9npjdrgjwlsffn0d9x0qbgxjqp";
-  };
-
-  nativeBuildInputs = [ cmake pkgconfig ];
-  buildInputs = [ libbladeRF soapysdr ];
-
-  cmakeFlags = [ "-DSoapySDR_DIR=${soapysdr}/share/cmake/SoapySDR/" ];
-
-
-  meta = with stdenv.lib; {
-    homepage = https://github.com/pothosware/SoapyBladeRF;
-    description = "SoapySDR plugin for BladeRF devices";
-    license = licenses.lgpl21;
-    maintainers = with maintainers; [ markuskowa ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/radio/soapybladerf/default.nix b/pkgs/applications/radio/soapybladerf/default.nix
new file mode 100644
index 000000000000..bab829e05e3a
--- /dev/null
+++ b/pkgs/applications/radio/soapybladerf/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub, cmake, pkgconfig
+, libbladeRF, soapysdr
+} :
+
+let
+  version = "0.4.0";
+
+in stdenv.mkDerivation {
+  name = "soapybladerf-${version}";
+
+  src = fetchFromGitHub {
+    owner = "pothosware";
+    repo = "SoapyBladeRF";
+    rev = "soapy-bladerf-${version}";
+    sha256 = "1gf1azfydw033nlg2bgs9cbsbp9npjdrgjwlsffn0d9x0qbgxjqp";
+  };
+
+  nativeBuildInputs = [ cmake pkgconfig ];
+  buildInputs = [ libbladeRF soapysdr ];
+
+  cmakeFlags = [ "-DSoapySDR_DIR=${soapysdr}/share/cmake/SoapySDR/" ];
+
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/pothosware/SoapyBladeRF;
+    description = "SoapySDR plugin for BladeRF devices";
+    license = licenses.lgpl21;
+    maintainers = with maintainers; [ markuskowa ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3fe7398124b2..8e0db70790dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12556,7 +12556,7 @@ in
 
   soapyairspy = callPackage ../applications/radio/soapyairspy { };
 
-  soapybladerf = callPackage ../applications/misc/soapybladerf { };
+  soapybladerf = callPackage ../applications/radio/soapybladerf { };
 
   soapyhackrf = callPackage ../applications/misc/soapyhackrf { };
 
