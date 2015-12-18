From: =?utf-8?q?Josef_Kemetm=C3=BCller?= <josef.kemetmueller@zamg.ac.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grib-api: init at 1.14.4
Date: Fri, 18 Dec 2015 15:35:15 +0000
Message-ID: <11811.patch.5b553893c18c@nixpkgs.nixlore.dev>
In-Reply-To: <11811@nixpkgs.nixlore.dev>
References: <11811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11811/commits/5b553893c18cdee7226ca563d21220e76e283d4a
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/grib-api/default.nix            | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/libraries/grib-api/default.nix

diff --git a/pkgs/development/libraries/grib-api/default.nix b/pkgs/development/libraries/grib-api/default.nix
new file mode 100644
index 000000000000..ee505b54e7e2
--- /dev/null
+++ b/pkgs/development/libraries/grib-api/default.nix
@@ -0,0 +1,32 @@
+{ fetchurl, stdenv, curl,
+  netcdf, jasper, openjpeg }:
+
+stdenv.mkDerivation rec{
+  name = "grib-api-${version}";
+  version = "1.14.4";
+
+  src = fetchurl {
+    url = https://software.ecmwf.int/wiki/download/attachments/3473437/grib_api-1.14.4-Source.tar.gz;
+    sha256 = "1w8z9y79wakhwv1r4rb4dwlh9pbyw367klcm6laxz91hhvfrpfq8";
+  };
+
+  buildInputs = [ netcdf
+                  jasper
+                  openjpeg
+                  curl     # Used for downloading during make test
+                ];
+  doCheck = true;
+
+  meta = with stdenv.lib; {
+    homepage = "https://software.ecmwf.int/wiki/display/GRIB/Home";
+    license = licenses.asl20;
+    description = "ECMWF Library for the GRIB file format";
+    longDescription = ''
+      The ECMWF GRIB API is an application program interface accessible from C,
+      FORTRAN and Python programs developed for encoding and decoding WMO FM-92
+      GRIB edition 1 and edition 2 messages.
+    '';
+
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b4541cc5502..e29a20e78b20 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6567,6 +6567,8 @@ let
 
   gperftools = callPackage ../development/libraries/gperftools { };
 
+  grib-api = callPackage ../development/libraries/grib-api { };
+
   gst_all_1 = recurseIntoAttrs(callPackage ../development/libraries/gstreamer {
     callPackage = pkgs.newScope (pkgs // { libav = pkgs.ffmpeg; });
   });
