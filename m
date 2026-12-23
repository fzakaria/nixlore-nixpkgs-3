From: "Giovanni Bassi" <giggio@giggio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.xlib-hotkeys: init at 2024.3.0
Date: Wed, 23 Dec 2026 17:38:01 +0000
Message-ID: <606557.patch.d9ae1dc7b1eb@nixpkgs.nixlore.dev>
In-Reply-To: <606557@nixpkgs.nixlore.dev>
References: <606557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606557/commits/d9ae1dc7b1ebb38886515ec3940f8567730a968b
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xlib-hotkeys/default.nix   | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/xlib-hotkeys/default.nix

diff --git a/pkgs/development/python-modules/xlib-hotkeys/default.nix b/pkgs/development/python-modules/xlib-hotkeys/default.nix
new file mode 100644
index 000000000000..86e8a1d5b3ec
--- /dev/null
+++ b/pkgs/development/python-modules/xlib-hotkeys/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  python-xlib,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "xlib-hotkeys";
+  version = "2024.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bkbilly";
+    repo = "xlib_hotkeys";
+    tag = finalAttrs.version;
+    hash = "sha256-9NqvxhRvmqLwUL6Y6i9oRY7+VaRefytGqiBzaEG/r4g=";
+  };
+
+  # Upstream pins its build backend with `~=` to versions from 2023. Nothing in the build actually
+  # needs them, and nixpkgs checks build dependencies, so relax them to what is available.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        'requires = ["setuptools~=68.0.0", "wheel~=0.40.0"]' \
+        'requires = ["setuptools"]'
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ python-xlib ];
+
+  # Upstream ships no test suite.
+  doCheck = false;
+
+  pythonImportsCheck = [ "xlib_hotkeys" ];
+
+  meta = {
+    description = "Register keyboard hotkeys to a callback function";
+    homepage = "https://github.com/bkbilly/xlib_hotkeys";
+    changelog = "https://github.com/bkbilly/xlib_hotkeys/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      giggio
+      bkbilly
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 25b27bc92aa2..f32b80c65039 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23359,6 +23359,8 @@ self: super: with self; {
 
   xknxproject = callPackage ../development/python-modules/xknxproject { };
 
+  xlib-hotkeys = callPackage ../development/python-modules/xlib-hotkeys { };
+
   xlrd = callPackage ../development/python-modules/xlrd { };
 
   xlsx2csv = callPackage ../development/python-modules/xlsx2csv { };
