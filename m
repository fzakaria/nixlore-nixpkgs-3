From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] rlite: init at git-2018-04-28
Date: Sun, 29 Apr 2018 23:01:45 +0000
Message-ID: <39691.patch.f789b9ab038b@nixpkgs.nixlore.dev>
In-Reply-To: <39691@nixpkgs.nixlore.dev>
References: <39691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39691/commits/f789b9ab038b1b745897c8a5f22d91d0266e699a
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rlite/default.nix | 37 ++++++++++++++++++++++++
 pkgs/os-specific/linux/rlite/module.nix  | 19 ++++++++++++
 pkgs/os-specific/linux/rlite/srcs.nix    | 26 +++++++++++++++++
 pkgs/top-level/all-packages.nix          |  4 +++
 4 files changed, 86 insertions(+)
 create mode 100644 pkgs/os-specific/linux/rlite/default.nix
 create mode 100644 pkgs/os-specific/linux/rlite/module.nix
 create mode 100644 pkgs/os-specific/linux/rlite/srcs.nix

diff --git a/pkgs/os-specific/linux/rlite/default.nix b/pkgs/os-specific/linux/rlite/default.nix
new file mode 100644
index 000000000000..bc7673c7357c
--- /dev/null
+++ b/pkgs/os-specific/linux/rlite/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchFromGitHub, zlib, protobuf
+, pkgconfig, libtool, cmake, which
+, python3Packages, swig
+ }:
+
+with (import ./srcs.nix { inherit stdenv fetchFromGitHub; });
+
+let
+  inherit (python3Packages) wrapPython python;
+
+in stdenv.mkDerivation rec {
+  name = "rlite-${version}";
+  inherit version src prePatch meta;
+
+  # outputs = [ "bin" "lib" "python" "dev" "out" ];
+
+  nativeBuildInputs = [ which cmake pkgconfig libtool swig wrapPython ];
+  buildInputs = [ zlib protobuf python ];
+
+  preConfigure = ''
+    ${stdenv.shell} ./configure --no-kernel --prefix $out
+  '';
+  postFixup = "wrapPythonPrograms";
+
+  # # split into multiple outputs
+  # postInstall = ''
+  #   echo "Splitting package outputs
+  #   mkdir -p $bin $lib $python/lib $dev
+  #   mv $out/bin $bin
+  #   mv $out/lib/python* $python/lib
+  #   mv $out/lib $lib
+  #   mv $out/include $dev
+  # '';
+
+  # code won't build with -Werror=unused-result
+  NIX_CFLAGS_COMPILE = "-w";
+}
diff --git a/pkgs/os-specific/linux/rlite/module.nix b/pkgs/os-specific/linux/rlite/module.nix
new file mode 100644
index 000000000000..6c7ee3c78137
--- /dev/null
+++ b/pkgs/os-specific/linux/rlite/module.nix
@@ -0,0 +1,19 @@
+{ stdenv, fetchFromGitHub, kernel }:
+
+with (import ./srcs.nix { inherit stdenv fetchFromGitHub; });
+
+stdenv.mkDerivation {
+  name = "rlite-${version}-${kernel.version}";
+  inherit version src prePatch meta;
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  hardeningDisable = [ "pic" ];
+
+  configurePhase = ''
+    ${stdenv.shell} ./configure --no-user --prefix $out \
+        --kernbuilddir ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build
+  '';
+  buildPhase = "make ker";
+  installPhase = "make ker_install";
+}
diff --git a/pkgs/os-specific/linux/rlite/srcs.nix b/pkgs/os-specific/linux/rlite/srcs.nix
new file mode 100644
index 000000000000..66a529de5baa
--- /dev/null
+++ b/pkgs/os-specific/linux/rlite/srcs.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub }:
+
+rec {
+  version = "git-2018-04-28";
+  src = fetchFromGitHub {
+    owner = "rlite";
+    repo = "rlite";
+    rev = "9bbe6366b0a66605456afb6d4968678eb7255072";
+    sha256 = "1rs9s69fw9xlp96asl5zdf9c01z2lzd1k4pwvdcda4zbji6nyhda";
+  };
+
+  prePatch = ''
+    find . -name CMakeLists.txt -exec sed -i 's|usr/||g' '{}' ';'
+    sed -e 's/REVISION=.*/REVISION="${src.rev}"/'           \
+        -e 's/REVISION_DATE=.*/REVISION_DATE="${version}"/' \
+        -i configure
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A light RINA implementation";
+    homepage = https://github.com/rlite/rlite;
+    license = licenses.lgpl21;
+    maintainers = with maintainers; [ rvl ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8b768d7e84d9..3a0213fea7ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13660,6 +13660,8 @@ with pkgs;
 
     prl-tools = callPackage ../os-specific/linux/prl-tools { };
 
+    rlite = callPackage ../os-specific/linux/rlite/module.nix { };
+
     sch_cake = callPackage ../os-specific/linux/sch_cake { };
 
     inherit (callPackage ../os-specific/linux/spl {})
@@ -20968,6 +20970,8 @@ with pkgs;
 
   retrofe = callPackage ../misc/emulators/retrofe { };
 
+  rlite = callPackage ../os-specific/linux/rlite { };
+
   rpl = callPackage ../tools/text/rpl {
     pythonPackages = python3Packages;
   };
