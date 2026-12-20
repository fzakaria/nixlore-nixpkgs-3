From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libwiipy: init at 0.6.0
Date: Sun, 20 Dec 2026 16:54:37 +0000
Message-ID: <605120.patch.96c7690582ab@nixpkgs.nixlore.dev>
In-Reply-To: <605120@nixpkgs.nixlore.dev>
References: <605120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605120/commits/96c7690582abb9d5c95a4a3f231a76e3b793dd60
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libwiipy/default.nix       | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/libwiipy/default.nix

diff --git a/pkgs/development/python-modules/libwiipy/default.nix b/pkgs/development/python-modules/libwiipy/default.nix
new file mode 100644
index 000000000000..7e8dc5bff1b6
--- /dev/null
+++ b/pkgs/development/python-modules/libwiipy/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pycryptodome,
+  requests,
+  types-requests,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  name = "libwiipy";
+  version = "0.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "NinjaCheetah";
+    repo = "libWiiPy";
+    rev = "539ced36a730e05638d4b9f104c6f2a80f1f75b2";
+    hash = "sha256-A0vE0/9avZp7j6vc2pQCOTfR+QHtk5K03p1BdLBz8M0=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pycryptodome
+    requests
+    types-requests
+  ];
+
+  pythonImportsCheck = [
+    "libWiiPy"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A modern Python library for handling files and formats used by the Wii";
+    homepage = "https://github.com/NinjaCheetah/libWiiPy";
+    changelog = "https://github.com/NinjaCheetah/libWiiPy/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+  };
+})
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c50a1b5114f9..a7ade8b753bc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9816,6 +9816,8 @@ self: super: with self; {
 
   libasyncns = callPackage ../development/python-modules/libasyncns { inherit (pkgs) libasyncns; };
 
+  libwiipy = callPackage ../development/python-modules/libwiipy { };
+
   libcap_ng = callPackage (
     {
       python,
