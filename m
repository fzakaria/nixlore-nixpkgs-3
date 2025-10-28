From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pyroscope-io: init at 1.4.0
Date: Tue, 28 Oct 2025 16:37:04 +0000
Message-ID: <456491.patch.ea93cc9afe3d@nixpkgs.nixlore.dev>
In-Reply-To: <456491@nixpkgs.nixlore.dev>
References: <456491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456491/commits/ea93cc9afe3d1d2d70b28c3592efccc5185cd590
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyroscope-io/default.nix   | 82 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyroscope-io/default.nix

diff --git a/pkgs/development/python-modules/pyroscope-io/default.nix b/pkgs/development/python-modules/pyroscope-io/default.nix
new file mode 100644
index 000000000000..dfa7d2ff3214
--- /dev/null
+++ b/pkgs/development/python-modules/pyroscope-io/default.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-rust,
+  rustPlatform,
+  rustc,
+  cargo,
+  pkg-config,
+  openssl,
+  cmake,
+  abseil-cpp,
+  python,
+  stdenv,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyroscope-io";
+  version = "1.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "grafana";
+    repo = "pyroscope-python";
+    tag = "python-${finalAttrs.version}";
+    hash = "sha256-e/c4gO8VtznOe60OAceKREgLBURBklGDeUS4UlfaoRY=";
+    fetchSubmodules = true;
+    preFetch = ''
+      export GIT_CONFIG_COUNT=1
+      export GIT_CONFIG_KEY_0="url.https://github.com/.insteadOf"
+      export GIT_CONFIG_VALUE_0="git@github.com:"
+    '';
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'setuptools (>=84.0.0,<84.1.0)' 'setuptools (>=83.0.0,<84.1.0)'
+    substituteInPlace dd-trace-py/CMakeLists.txt \
+      --replace-fail 'FetchContent_MakeAvailable(absl)' "find_package(absl CONFIG REQUIRED)"
+  '';
+
+  build-system = [
+    setuptools
+    setuptools-rust
+    rustPlatform.cargoSetupHook
+    rustc
+    cargo
+    pkg-config
+    cmake
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  buildInputs = [
+    openssl
+    abseil-cpp
+  ];
+
+  cargoRoot = "rust";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    cargoRoot = "rust";
+    hash = "sha256-yOlesb4jSzzpo1sg6vfaS+conPUAgyc+okQZ++EntYE=";
+  };
+
+  doCheck = false; # requires Go
+
+  pythonImportsCheck = [ "pyroscope_io" ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf $out/${python.sitePackages}/pyroscope/_native.*.so \
+      --add-needed ${abseil-cpp}/lib/libabsl_raw_hash_set.so.*
+  '';
+
+  meta = {
+    description = "Pyroscope continuous profiling agent for Python applications";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.fliegendewurst ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cdc115489fe4..e3a47d2a1559 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16539,6 +16539,8 @@ self: super: with self; {
 
   pyroma = callPackage ../development/python-modules/pyroma { };
 
+  pyroscope-io = callPackage ../development/python-modules/pyroscope-io { };
+
   pyroute2 = callPackage ../development/python-modules/pyroute2 { };
 
   pyrsistent = callPackage ../development/python-modules/pyrsistent { };
