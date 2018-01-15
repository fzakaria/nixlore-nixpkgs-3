From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] mrtrix3: init at 0.3.16
Date: Mon, 15 Jan 2018 08:06:41 +0000
Message-ID: <33892.patch.ca3ba3723052@nixpkgs.nixlore.dev>
In-Reply-To: <33892@nixpkgs.nixlore.dev>
References: <33892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33892/commits/ca3ba3723052ae7a833360f261f8bf7eed9ea99b
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           |  1 +
 .../science/biology/mrtrix/default.nix        | 68 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 71 insertions(+)
 create mode 100644 pkgs/applications/science/biology/mrtrix/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index d335f7f3b938..e45ccbe8f5dc 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -60,6 +60,7 @@
   arobyn = "Alexei Robyn <shados@shados.net>";
   artuuge = "Artur E. Ruuge <artuuge@gmail.com>";
   ashalkhakov = "Artyom Shalkhakov <artyom.shalkhakov@gmail.com>";
+  ashgillman = "Ashley Gillman <gillmanash@gmail.com>";
   aske = "Kirill Boltaev <aske@fmap.me>";
   asppsa = "Alastair Pharo <asppsa@gmail.com>";
   astsmtl = "Alexander Tsamutali <astsmtl@yandex.ru>";
diff --git a/pkgs/applications/science/biology/mrtrix/default.nix b/pkgs/applications/science/biology/mrtrix/default.nix
new file mode 100644
index 000000000000..ea6134833424
--- /dev/null
+++ b/pkgs/applications/science/biology/mrtrix/default.nix
@@ -0,0 +1,68 @@
+{ stdenv
+, fetchFromGitHub
+, python2Packages
+, eigen
+, mesa
+, qt56
+, x11
+, zlib
+}:
+
+stdenv.mkDerivation rec {
+  name = "MRtrix3-${version}";
+  version = "0.3.16";
+
+  src = fetchFromGitHub {
+    owner = "MRtrix3";
+    repo = "mrtrix3";
+    rev = "${version}";
+    sha256 = "1h2r1i6qs09cpb476cqwk5fcq7q2g4cqrzadavvf3bz66dr81ir8";
+  };
+
+  nativeBuildInputs = [
+    qt56.qmake
+    qt56.qtscript
+  ];
+  buildInputs = [
+    python2Packages.python
+    python2Packages.numpy
+    eigen
+    mesa
+    qt56.qtsvg
+    x11
+    zlib
+  ];
+
+  EIGEN_CFLAGS = "-isystem ${eigen}/include/eigen3";
+  dontAddPrefix = true;
+  configurePhase = ''
+    runHook preConfigure
+    LD=$CXX ./configure
+  '';
+  buildPhase = ''
+    if [ -z "$enableParallelBuilding" ]; then
+      export NUMBER_OF_PROCESSORS="1"
+    else
+      export NUMBER_OF_PROCESSORS="$NIX_BUILD_CORES"
+    fi
+    ./build
+  '';
+  enableParallelBuilding = false;
+  installPhase = ''
+    mkdir -p $out
+    mv release/{bin,lib} $out
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Advanced tools for the analysis of diffusion MRI data";
+    longDescription = ''
+      MRtrix3 provides a set of tools to perform various types of diffusion
+      MRI analyses, from various forms of tractography through to
+      next-generation group-level analyses.
+    '';
+    homepage = http://www.mrtrix.org/;
+    license = licenses.mpl20;
+    maintainers = [ maintainers.ashgillman ];
+    platforms = platforms.linux;
+};
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ad77d0f98a8..7422894a981c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18870,6 +18870,8 @@ with pkgs;
 
   mrbayes = callPackage ../applications/science/biology/mrbayes { };
 
+  mrtrix3 = callPackage ../applications/science/biology/mrtrix { };
+
   minc-tools = callPackage ../applications/science/biology/minc-tools { };
 
   ncbi_tools = callPackage ../applications/science/biology/ncbi-tools { };
