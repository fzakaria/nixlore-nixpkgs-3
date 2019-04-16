From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dealii: init at 9.0.1
Date: Tue, 16 Apr 2019 13:22:11 +0000
Message-ID: <59714.patch.6ed670d7711c@nixpkgs.nixlore.dev>
In-Reply-To: <59714@nixpkgs.nixlore.dev>
References: <59714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59714/commits/6ed670d7711c05706d8eeaa121b8c8a7ee01d7d1
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/dealii/default.nix | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/libraries/science/math/dealii/default.nix

diff --git a/pkgs/development/libraries/science/math/dealii/default.nix b/pkgs/development/libraries/science/math/dealii/default.nix
new file mode 100644
index 000000000000..cb2d8979be1f
--- /dev/null
+++ b/pkgs/development/libraries/science/math/dealii/default.nix
@@ -0,0 +1,27 @@
+{ stdenv
+, fetchFromGitHub
+, cmake
+, mpi
+}:
+
+stdenv.mkDerivation rec {
+  name = "dealii-${version}";
+  version = "9.0.1";
+
+  src = fetchFromGitHub {
+    owner = "dealii";
+    repo = "dealii";
+    rev = "v${version}";
+    sha256 = "01vz85fcm092bkbk4ib356j80b2hdwcxykkrhyrkw2pbas2npvnf";
+  };
+
+  buildInputs = [ cmake mpi ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/dealii/dealii;
+    description = "Computational solution of partial differential equations using adaptive finite elements";
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ costrouc ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e1d5794dcd7..fbf62ba43521 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21991,6 +21991,10 @@ in
 
   cliquer = callPackage ../development/libraries/science/math/cliquer { };
 
+  dealii = callPackage ../development/libraries/science/math/dealii {
+    mpi = openmpi;
+  };
+
   ecos = callPackage ../development/libraries/science/math/ecos { };
 
   flintqs = callPackage ../development/libraries/science/math/flintqs { };
