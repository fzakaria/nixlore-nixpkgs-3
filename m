From: "Roosembert Palacios" <roosembert.palacios@epfl.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] soapysdr: init at 0.6.1
Date: Wed, 14 Mar 2018 20:13:48 +0000
Message-ID: <37020.patch.0d03fe94000d@nixpkgs.nixlore.dev>
In-Reply-To: <37020@nixpkgs.nixlore.dev>
References: <37020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37020/commits/0d03fe94000dcfd876442b5909907def0a88220a
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Roosembert Palacios <roosembert.palacios@epfl.ch>
---
 pkgs/applications/misc/soapysdr/default.nix | 34 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/misc/soapysdr/default.nix

diff --git a/pkgs/applications/misc/soapysdr/default.nix b/pkgs/applications/misc/soapysdr/default.nix
new file mode 100644
index 000000000000..e21a0c230632
--- /dev/null
+++ b/pkgs/applications/misc/soapysdr/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchurl, cmake, python2, python3, python2Packages, python3Packages, swig, ncurses, doxygen }:
+
+stdenv.mkDerivation rec {
+  version = "0.6.1";
+  name = "SoapySDR-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/pothosware/SoapySDR/archive/soapy-sdr-${version}.tar.gz";
+    sha256 = "1xz9s46zd4684vgsma73kpix79i5rvvas8r92yyj9ywda51qxkrf";
+  };
+
+  buildInputs = [ cmake python2 python3 python2Packages.numpy python3Packages.numpy swig ncurses doxygen];
+
+  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release"
+                 "-DUSE_PYTHON_CONFIG=ON"
+                 "-DPYTHON_EXECUTABLE=${python2}/bin/python"
+                 "-DPYTHON3_EXECUTABLE=${python3}/bin/python"
+               ];
+
+  configurePhase = ''
+    mkdir -p build
+    pushd build
+
+    cmake .. -DCMAKE_INSTALL_PREFIX=$out $cmakeFlags
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Vendor and platform neutral SDR support library.";
+    homepage = https://github.com/pothosware/SoapySDR/wiki;
+    license = licenses.boost;
+    maintainers = with maintainers; [ roosemberth ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5445166afd4..da6498f3df5d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17496,6 +17496,8 @@ with pkgs;
 
   spice-vdagent = callPackage ../applications/virtualization/spice-vdagent { };
 
+  soapysdr = callPackage ../applications/misc/soapysdr { };
+
   spideroak = callPackage ../applications/networking/spideroak { };
 
   squishyball = callPackage ../applications/audio/squishyball {
