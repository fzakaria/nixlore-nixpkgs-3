From: "James D. Trotter" <james@simula.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] hypre: init at 2.14.0
Date: Wed, 06 Feb 2019 19:26:57 +0000
Message-ID: <55358.patch.a6a9e03907ed@nixpkgs.nixlore.dev>
In-Reply-To: <55358@nixpkgs.nixlore.dev>
References: <55358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55358/commits/a6a9e03907ed8b5786aa5820ad231521b6429e0d
X-GitHub-Login: jamtrott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/hypre/default.nix  | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/libraries/science/math/hypre/default.nix

diff --git a/pkgs/development/libraries/science/math/hypre/default.nix b/pkgs/development/libraries/science/math/hypre/default.nix
new file mode 100644
index 000000000000..039c64d97e6f
--- /dev/null
+++ b/pkgs/development/libraries/science/math/hypre/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, gfortran, cmake, openmpi }:
+
+stdenv.mkDerivation rec {
+  name = "hypre";
+  version = "2.14.0";
+
+  src = fetchurl {
+    url = "https://github.com/LLNL/hypre/archive/v${version}.tar.gz";
+    sha256 = "0v515i73bvaz378h5465b1dy9v2gf924zy2q94cpq4qqarawvkqh";
+  };
+
+  sourceRoot = "${name}-${version}/src";
+
+  preConfigure = ''
+    cmakeFlags="$cmakeFlags -DHYPRE_INSTALL_PREFIX=$out -DHYPRE_SHARED=ON -DCMAKE_SHARED_LINKER_FLAGS=\"-lmpi\""
+  '';
+
+  buildInputs = [ cmake gfortran openmpi ];
+
+  meta = {
+    description = "Scalable linear solvers and multigrid methods";
+    homepage = https://computation.llnl.gov/projects/hypre-scalable-linear-solvers-multigrid-methods;
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.all;
+    maintainers = with stdenv.lib.maintainers; [ jamtrott ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b61ad101db0..026a00ac2870 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10328,6 +10328,8 @@ in
 
   hyperscan = callPackage ../development/libraries/hyperscan { };
 
+  hypre = callPackage ../development/libraries/science/math/hypre { };
+
   icu58 = callPackage (import ../development/libraries/icu/58.nix fetchurl) ({
     nativeBuildRoot = buildPackages.icu58.override { buildRootOnly = true; };
   } //
