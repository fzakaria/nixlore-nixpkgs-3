From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pymicro-features: init at 2.0.2
Date: Tue, 15 Dec 2026 06:58:05 +0000
Message-ID: <602655.patch.9f764e0ae000@nixpkgs.nixlore.dev>
In-Reply-To: <602655@nixpkgs.nixlore.dev>
References: <602655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602655/commits/9f764e0ae000e777b1b283f3a1148c92feaf3feb
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215065805.hwGzS_r2Hnm3Lf5xWheouB-WGtzF5Eh5IC9wJQZm9GI@z>

---
 .../pymicro-features/default.nix              | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymicro-features/default.nix

diff --git a/pkgs/development/python-modules/pymicro-features/default.nix b/pkgs/development/python-modules/pymicro-features/default.nix
new file mode 100644
index 000000000000..94c31c5677eb
--- /dev/null
+++ b/pkgs/development/python-modules/pymicro-features/default.nix
@@ -0,0 +1,41 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pytestCheckHook,
+  setuptools,
+  syrupy,
+  wheel,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "pymicro-features";
+  version = "2.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rhasspy";
+    repo = "pymicro-features";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bCvrsvifUxM7jfqBePmcYviZ5pIy1ZApq48Pu/5b7AM=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    syrupy
+  ];
+
+  pythonImportsCheck = [ "pymicro_features" ];
+
+  meta = {
+    description = "Audio feature extraction for microWakeWord";
+    homepage = "https://github.com/rhasspy/pymicro-features";
+    changelog = "https://github.com/rhasspy/pymicro-features/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ charludo ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62caea454682..c3aa20c1b500 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15880,6 +15880,8 @@ self: super: with self; {
 
   pymfy = callPackage ../development/python-modules/pymfy { };
 
+  pymicro-features = callPackage ../development/python-modules/pymicro-features { };
+
   pymicro-vad = callPackage ../development/python-modules/pymicro-vad { };
 
   pymicrobot = callPackage ../development/python-modules/pymicrobot { };
