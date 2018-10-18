From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] MCFM: init at 8.2
Date: Thu, 18 Oct 2018 17:41:10 +0000
Message-ID: <48674.patch.493944f1a6cc@nixpkgs.nixlore.dev>
In-Reply-To: <48674@nixpkgs.nixlore.dev>
References: <48674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48674/commits/493944f1a6cc51cbf2855d33e66719ec9b86c722
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/physics/MCFM/default.nix          | 50 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/applications/science/physics/MCFM/default.nix

diff --git a/pkgs/applications/science/physics/MCFM/default.nix b/pkgs/applications/science/physics/MCFM/default.nix
new file mode 100644
index 000000000000..71e2294c0a6b
--- /dev/null
+++ b/pkgs/applications/science/physics/MCFM/default.nix
@@ -0,0 +1,50 @@
+{ stdenv, fetchurl, gfortran, lhapdf }:
+
+stdenv.mkDerivation rec {
+  name = "MCFM-${version}";
+  version = "8.2";
+
+  src = fetchurl {
+    url = "https://mcfm.fnal.gov/${name}.tar.gz";
+    sha256 = "1z9vm3dsy4sf3n8vhrkif5hh4yv59fwsfd98vhwjbsfbsf13fph7";
+  };
+
+  preConfigure = ''
+    patchShebangs ./
+    substituteInPlace makefile \
+      --replace "-Wl,-rpath=" "-Wl,-rpath,"
+  '';
+
+  buildInputs = [ gfortran ];
+  configurePhase = ''
+    runHook preConfigure
+
+    ./Install
+
+    runHook postConfigure
+  '';
+
+  makeFlags = [
+    "PDFROUTINES=LHAPDF"
+    "LHAPDFLIB=${lhapdf}/lib"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out"/bin
+    mv Bin/mcfm_omp "$out"/bin/mcfm_omp
+    mkdir "$out"/share
+    mv Bin/ "$out"/share/MCFM/
+
+    runHook postInstall
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Monte Carlo for FeMtobarn processes";
+    homepage = https://mcfm.fnal.gov;
+    license = licenses.free;
+    maintainers = with maintainers; [ veprbl ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b8b09186acc5..a33847c1d3de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21199,6 +21199,8 @@ with pkgs;
 
   ### PHYSICS
 
+  mcfm = callPackage ../applications/science/physics/MCFM { stdenv = gccStdenv; };
+
   sacrifice = callPackage ../applications/science/physics/sacrifice {};
 
   sherpa = callPackage ../applications/science/physics/sherpa {};
