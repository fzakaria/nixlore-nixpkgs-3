From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cython-cmake: init at 0.3.0
Date: Fri, 25 Dec 2026 14:29:41 +0000
Message-ID: <607237.patch.c017f6c432c7@nixpkgs.nixlore.dev>
In-Reply-To: <607237@nixpkgs.nixlore.dev>
References: <607237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607237/commits/c017f6c432c71f91c550b24571e24cc216d22117
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cython-cmake/default.nix   | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/cython-cmake/default.nix

diff --git a/pkgs/development/python-modules/cython-cmake/default.nix b/pkgs/development/python-modules/cython-cmake/default.nix
new file mode 100644
index 000000000000..4616e43536e3
--- /dev/null
+++ b/pkgs/development/python-modules/cython-cmake/default.nix
@@ -0,0 +1,39 @@
+{
+  buildPythonPackage,
+  cython,
+  fetchFromGitHub,
+  hatchling,
+  hatch-vcs,
+  lib,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "cython-cmake";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "scikit-build";
+    repo = "cython-cmake";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Gt2sI+kmV284SFLj4N5EV7glp2IxFX5ttXTB9iU4xU0=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    cython
+  ];
+
+  meta = {
+    changelog = "https://github.com/scikit-build/cython-cmake/releases/tag/${finalAttrs.src.tag}";
+    description = "CMake helpers for building Cython modules";
+    homepage = "https://github.com/scikit-build/cython-cmake";
+    license = lib.licenses.asl20;
+    mainProgram = "cython-cmake";
+    maintainers = with lib.maintainers; [ hythera ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00cf4bbc65b3..624cee11f452 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4093,6 +4093,8 @@ self: super: with self; {
 
   cython = callPackage ../development/python-modules/cython { };
 
+  cython-cmake = callPackage ../development/python-modules/cython-cmake { };
+
   cython-test-exception-raiser =
     callPackage ../development/python-modules/cython-test-exception-raiser
       { };
