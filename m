From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pymicro-wakeword: init at 2.5.0
Date: Tue, 15 Dec 2026 06:58:06 +0000
Message-ID: <602655.patch.506ba4d69f4e@nixpkgs.nixlore.dev>
In-Reply-To: <602655@nixpkgs.nixlore.dev>
References: <602655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602655/commits/506ba4d69f4e65f98af78302aa699199dcbf3d1a
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215065806.0vxdzF8jr34SENGn0aJs93EOlMQOxYbbsU5wphE2lUA@z>

---
 .../pymicro-wakeword/default.nix              | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymicro-wakeword/default.nix

diff --git a/pkgs/development/python-modules/pymicro-wakeword/default.nix b/pkgs/development/python-modules/pymicro-wakeword/default.nix
new file mode 100644
index 000000000000..fadd81ac868c
--- /dev/null
+++ b/pkgs/development/python-modules/pymicro-wakeword/default.nix
@@ -0,0 +1,51 @@
+{
+  autoPatchelfHook,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  numpy,
+  pymicro-features,
+  pytestCheckHook,
+  setuptools,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "pymicro-wakeword";
+  version = "2.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "OHF-Voice";
+    repo = "pymicro-wakeword";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hyCH0yMUyQbAER+kvIgdlMDSbH4RVq7tFaxSprqCdRw=";
+  };
+
+  # Picks the vendored prebuilt libtensorflowlite_c for the build platform
+  # (same approach as pyopen-wakeword).
+  postPatch = ''
+    python ./script/copy_lib
+  '';
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    numpy
+    pymicro-features
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pymicro_wakeword" ];
+
+  meta = {
+    description = "Wake word detection with microWakeWord models";
+    homepage = "https://github.com/OHF-Voice/pymicro-wakeword";
+    changelog = "https://github.com/OHF-Voice/pymicro-wakeword/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ charludo ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c3aa20c1b500..1a9acfb212f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15884,6 +15884,8 @@ self: super: with self; {
 
   pymicro-vad = callPackage ../development/python-modules/pymicro-vad { };
 
+  pymicro-wakeword = callPackage ../development/python-modules/pymicro-wakeword { };
+
   pymicrobot = callPackage ../development/python-modules/pymicrobot { };
 
   pymiele = callPackage ../development/python-modules/pymiele { };
