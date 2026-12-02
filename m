From: "fluffy-den" <louisquentin.pa.noe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.grimp: init at 3.20
Date: Wed, 02 Dec 2026 21:10:33 +0000
Message-ID: <596810.patch.ca6873af982c@nixpkgs.nixlore.dev>
In-Reply-To: <596810@nixpkgs.nixlore.dev>
References: <596810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596810/commits/ca6873af982ca68942580dafdaef22f2e0ab07d1
X-GitHub-Login: fluffy-den
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202211033.sfmQkwgVkm-5b2uFN7gKuwbo3bhGhjMpjj496lz9xdg@z>

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 .../python-modules/grimp/default.nix          | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/grimp/default.nix

diff --git a/pkgs/development/python-modules/grimp/default.nix b/pkgs/development/python-modules/grimp/default.nix
new file mode 100644
index 000000000000..6e649ddb62d2
--- /dev/null
+++ b/pkgs/development/python-modules/grimp/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  nix-update-script,
+  python,
+  runCommand,
+  rustPlatform,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "grimp";
+  version = "3.20";
+
+  pyproject = true;
+
+  # The GitHub repository does not commit a Cargo.lock, but the PyPI sdist
+  # ships rust/Cargo.lock. Fetching the sdist is therefore the only way to
+  # vendor the Rust dependencies reproducibly.
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-9uMFLZzoWvLZMK1ShdLtUxHq0q8VQq3Z9y5YfvZ5wls=";
+  };
+
+  # The crate lives in rust/, so cargoSetupHook needs cargoRoot to locate the
+  # lockfile it validates.
+  cargoRoot = "rust";
+
+  # importCargoLock cannot read a file inside the sdist tarball, so vendor
+  # from the unpacked source instead.
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      cargoRoot
+      ;
+    hash = "sha256-2PsROjwHYmT95DUdLo3KalZ3RQF6d6u56hsQThu14E8=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  dependencies = [ ];
+
+  # The sdist ships no Python test suite: upstream's tests/ directory exists
+  # only in the git repository, and the bundled rust/tests are cargo tests
+  # that maturinBuildHook does not run. The Python suite would additionally
+  # need pytest, pytest-benchmark, pyyaml, syrupy, pytest-stub and the flask,
+  # django, sqlalchemy and requests sample projects.
+  doCheck = false;
+
+  pythonImportsCheck = [ "grimp" ];
+
+  passthru = {
+    tests.build-graph =
+      runCommand "grimp-build-graph"
+        {
+          nativeBuildInputs = [ (python.withPackages (_: [ finalAttrs.finalPackage ])) ];
+        }
+        ''
+          python -c "import grimp; g = grimp.build_graph('grimp', include_external_packages=False); assert len(g.modules) > 0; print(len(g.modules))" > $out
+          grep -qE '^[0-9]+$' $out
+        '';
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Builds a queryable graph of the imports within one or more Python packages";
+    homepage = "https://github.com/python-grimp/grimp";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.fluffy-den ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6b547a49a506..3f7f7f5c1480 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7447,6 +7447,8 @@ self: super: with self; {
 
   griffelib = callPackage ../development/python-modules/griffelib { };
 
+  grimp = callPackage ../development/python-modules/grimp { };
+
   grip = callPackage ../development/python-modules/grip { };
 
   groestlcoin-hash = callPackage ../development/python-modules/groestlcoin-hash { };
