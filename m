From: "Giovanni Bassi" <giggio@giggio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nvsmi: init at 0.4.2
Date: Wed, 23 Dec 2026 17:31:58 +0000
Message-ID: <606554.patch.1f576cb4a66f@nixpkgs.nixlore.dev>
In-Reply-To: <606554@nixpkgs.nixlore.dev>
References: <606554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606554/commits/1f576cb4a66ffcfefeb359e89ddd5b8e1467d82d
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nvsmi/default.nix          | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/nvsmi/default.nix

diff --git a/pkgs/development/python-modules/nvsmi/default.nix b/pkgs/development/python-modules/nvsmi/default.nix
new file mode 100644
index 000000000000..467fe465f46e
--- /dev/null
+++ b/pkgs/development/python-modules/nvsmi/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "nvsmi";
+  version = "0.4.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pmav99";
+    repo = "nvsmi";
+    tag = finalAttrs.version;
+    hash = "sha256-oyvkxW9dNxc3Izko88BcVSDQJcpafN6qoxuPt69n5Cg=";
+  };
+
+  # Packaged before poetry split its build backend out into poetry-core, so the declared backend no
+  # longer exists. Unmaintained since 2020, so this will not be fixed upstream.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "poetry.masonry.api" "poetry.core.masonry.api" \
+      --replace-fail 'poetry>=0.12' 'poetry-core'
+  '';
+
+  build-system = [ poetry-core ];
+
+  # The test suite needs an NVIDIA GPU and a working nvidia-smi.
+  doCheck = false;
+
+  pythonImportsCheck = [ "nvsmi" ];
+
+  meta = {
+    description = "Friendly wrapper to nvidia-smi";
+    homepage = "https://github.com/pmav99/nvsmi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ giggio ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4aac9b95c65..f6201b5013f6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12662,6 +12662,8 @@ self: super: with self; {
 
   nvmath-python = callPackage ../development/python-modules/nvmath-python { };
 
+  nvsmi = callPackage ../development/python-modules/nvsmi { };
+
   nvtx = callPackage ../development/python-modules/nvtx {
     # Only for its source and versions. Every CUDA package set from 12.9 on has the same source
     # build, while earlier ones (possibly the default cudaPackages) use the redistributable.
