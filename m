From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.libtwlpy: init at 0.1.0
Date: Sun, 20 Dec 2026 16:54:38 +0000
Message-ID: <605120.patch.2c781d946886@nixpkgs.nixlore.dev>
In-Reply-To: <605120@nixpkgs.nixlore.dev>
References: <605120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605120/commits/2c781d94688608056be5056b7d43a5269e57b7f0
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libtwlpy/default.nix       | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/libtwlpy/default.nix

diff --git a/pkgs/development/python-modules/libtwlpy/default.nix b/pkgs/development/python-modules/libtwlpy/default.nix
new file mode 100644
index 000000000000..727209d85c5c
--- /dev/null
+++ b/pkgs/development/python-modules/libtwlpy/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pycryptodome,
+  requests,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "libtwlpy";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "NinjaCheetah";
+    repo = "libTWLPy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hXd6p9mUxNB1cUy+WhAqSM/7lNYNqVQUmdlHdjI1Ypc=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pycryptodome
+    requests
+  ];
+
+  pythonImportsCheck = [
+    "libTWLPy"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A modern Python library for handling files and formats used by the DSi";
+    homepage = "https://github.com/NinjaCheetah/libTWLPy";
+    changelog = "https://github.com/NinjaCheetah/libTWLPy/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a7ade8b753bc..82c68a26b6c5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9818,6 +9818,8 @@ self: super: with self; {
 
   libwiipy = callPackage ../development/python-modules/libwiipy { };
 
+  libtwlpy = callPackage ../development/python-modules/libtwlpy { };
+
   libcap_ng = callPackage (
     {
       python,
