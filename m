From: "Giovanni Bassi" <giggio@giggio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyamdgpuinfo: init at 2.1.8
Date: Wed, 23 Dec 2026 17:34:14 +0000
Message-ID: <606555.patch.265dcf089828@nixpkgs.nixlore.dev>
In-Reply-To: <606555@nixpkgs.nixlore.dev>
References: <606555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606555/commits/265dcf0898287ee7b8820dc2e7f4eb5122465498
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyamdgpuinfo/default.nix   | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyamdgpuinfo/default.nix

diff --git a/pkgs/development/python-modules/pyamdgpuinfo/default.nix b/pkgs/development/python-modules/pyamdgpuinfo/default.nix
new file mode 100644
index 000000000000..1af592bbd057
--- /dev/null
+++ b/pkgs/development/python-modules/pyamdgpuinfo/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  cython,
+  setuptools,
+
+  # buildInputs
+  libdrm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyamdgpuinfo";
+  version = "2.1.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mark9064";
+    repo = "pyamdgpuinfo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-K4PcIgYn9lC6iHNjL9AQ1dUQEBueWbAF98BPC/xiBgE=";
+  };
+
+  # The Cython extension is compiled against libdrm's amdgpu headers, which upstream looks for at the
+  # Debian/Arch location.
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail \
+        'include_dirs=["/usr/include/libdrm"]' \
+        'include_dirs=["${libdrm.dev}/include/libdrm"]'
+  '';
+
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  buildInputs = [ libdrm ];
+
+  # Upstream ships no test suite, and reading GPU stats needs an AMD card anyway.
+  doCheck = false;
+
+  pythonImportsCheck = [ "pyamdgpuinfo" ];
+
+  meta = {
+    description = "AMD GPU stats";
+    homepage = "https://github.com/mark9064/pyamdgpuinfo";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ giggio ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4aac9b95c65..cb3b0032269c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14826,6 +14826,8 @@ self: super: with self; {
 
   pyalsaaudio = callPackage ../development/python-modules/pyalsaaudio { };
 
+  pyamdgpuinfo = callPackage ../development/python-modules/pyamdgpuinfo { };
+
   pyamg = callPackage ../development/python-modules/pyamg { };
 
   pyaml = callPackage ../development/python-modules/pyaml { };
