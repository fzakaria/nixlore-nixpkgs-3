From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.licensedcode-index: init at 33.0.0
Date: Thu, 31 Dec 2026 13:29:14 +0000
Message-ID: <609829.patch.f62cc8df4434@nixpkgs.nixlore.dev>
In-Reply-To: <609829@nixpkgs.nixlore.dev>
References: <609829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609829/commits/f62cc8df443482168687aa070964f67b41fe4730
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../licensedcode-index/default.nix            | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/licensedcode-index/default.nix

diff --git a/pkgs/development/python-modules/licensedcode-index/default.nix b/pkgs/development/python-modules/licensedcode-index/default.nix
new file mode 100644
index 000000000000..187a9f2e3892
--- /dev/null
+++ b/pkgs/development/python-modules/licensedcode-index/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  flot,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "licensedcode-index";
+  version = "33.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "licensedcode_index";
+    inherit (finalAttrs) version;
+    hash = "sha256-acfcY7Q0kya/LtU64xOh/rXrRTNBURUP+yY3EyP1BgE=";
+  };
+
+  build-system = [ flot ];
+
+  # Data-only pre-built license index package; no test suite
+  doCheck = false;
+
+  meta = {
+    description = "Pre-built ScanCode licensedb license and license rules index";
+    homepage = "https://github.com/aboutcode-org/scancode-toolkit";
+    license = with lib.licenses; [
+      asl20
+      cc-by-40
+    ];
+    maintainers = [ ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1d2b5317a7b5..c04cf94804a6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10138,6 +10138,8 @@ self: super: with self; {
 
   license-expression = callPackage ../development/python-modules/license-expression { };
 
+  licensedcode-index = callPackage ../development/python-modules/licensedcode-index { };
+
   licomp = callPackage ../development/python-modules/licomp { };
 
   licomp-doubleopen = callPackage ../development/python-modules/licomp-doubleopen { };
