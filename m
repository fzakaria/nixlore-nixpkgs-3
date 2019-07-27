From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sequoia: init at 0.9.0
Date: Sat, 27 Jul 2019 18:36:55 +0000
Message-ID: <65475.patch.b9b75d971f6d@nixpkgs.nixlore.dev>
In-Reply-To: <65475@nixpkgs.nixlore.dev>
References: <65475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65475/commits/b9b75d971f6d881cd0ae21ec92833d639f5a3520
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/sequoia/default.nix | 67 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 pkgs/top-level/python-packages.nix      |  4 ++
 3 files changed, 73 insertions(+)
 create mode 100644 pkgs/tools/security/sequoia/default.nix

diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
new file mode 100644
index 000000000000..2860bcefd075
--- /dev/null
+++ b/pkgs/tools/security/sequoia/default.nix
@@ -0,0 +1,67 @@
+{ stdenv, fetchFromGitLab, lib
+, git, nettle, llvmPackages_8, cargo, rustc
+, rustPlatform, pkgconfig, glib
+, openssl, sqlite, capnproto
+, pythonSupport ? true, python37Packages ? null
+}:
+
+assert pythonSupport -> python37Packages != null;
+
+rustPlatform.buildRustPackage rec {
+  version = "0.9.0";
+  pname = "sequoia";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.com";
+    owner = "sequoia-pgp";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "13dzwdzz33dy2lgnznsv8wqnw2501f2ggrkfwpqy5x6d1kgms8rj";
+  };
+  cargoSha256 = "1zcnkpzcar3a2fk2rn3i3nb70b59ds9fpfa44f15r3aaxajsdhdi";
+
+  nativeBuildInputs = [
+    pkgconfig
+    cargo
+    rustc
+    git
+    llvmPackages_8.libclang
+    llvmPackages_8.clang
+  ]
+    ++ lib.optional pythonSupport python37Packages.cffi
+    ++ lib.optional pythonSupport python37Packages.pytest
+    ++ lib.optional pythonSupport python37Packages.pytestrunner
+    ++ lib.optional pythonSupport python37Packages.setuptools
+  ;
+  buildInputs = [
+    openssl
+    sqlite
+    nettle
+    capnproto
+  ]
+    ++ lib.optional pythonSupport python37Packages.python
+    ++ lib.optional pythonSupport python37Packages.cffi
+  ;
+  LIBCLANG_PATH = "${llvmPackages_8.libclang}/lib";
+
+  # Set the Epoch to 1980; otherwise the Python wheel/zip code 
+  # gets very angry SOURCE_DATE_EPOCH=315532800;
+  preConfigure = ''
+    find . -type f | while read file; do
+      touch -d @315532800 $file
+    done
+  '';
+  # Python bindings are enabled by default in the source distribution
+  installPhase = if pythonSupport then ''
+    make PREFIX=$out PYTHONPATH=$out/lib/python3.7/site-packages:$PYTHONPATH install
+  '' else ''
+    make PREFIX=$out PYTHON=disable install
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A Cool OpenPGP Library";
+    homepage = "https://sequoia-pgp.org/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c94c2999c177..dab1fd1482f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24356,6 +24356,8 @@ in
 
   sequelpro = callPackage ../applications/misc/sequelpro {};
 
+  sequoia = callPackage ../tools/security/sequoia { };
+
   sidequest = callPackage ../applications/misc/sidequest {};
 
   maphosts = callPackage ../tools/networking/maphosts {};
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9537be075ec8..5e14eda6fbe2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4610,6 +4610,10 @@ in {
 
   seqdiag = callPackage ../development/python-modules/seqdiag { };
 
+  sequoia = toPythonModule (callPackage ../tools/security/sequoia {
+    pythonSupport = true;
+  });
+
   safe = callPackage ../development/python-modules/safe { };
 
   sampledata = callPackage ../development/python-modules/sampledata { };
