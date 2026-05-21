From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.entroly-core: init at 1.0.93
Date: Thu, 21 May 2026 14:27:22 +0000
Message-ID: <522675.patch.abb73c284276@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/abb73c284276fc4d8b7cd68b7ca643dc1c089948
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/entroly-core/default.nix   | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  3 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/python-modules/entroly-core/default.nix

diff --git a/pkgs/development/python-modules/entroly-core/default.nix b/pkgs/development/python-modules/entroly-core/default.nix
new file mode 100644
index 000000000000..ee224cefd322
--- /dev/null
+++ b/pkgs/development/python-modules/entroly-core/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  # build-system
+  rustPlatform,
+
+  # passthru
+  nix-update-script,
+
+  # tests
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "entroly-core";
+  version = "1.0.93";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "juyterman1000";
+    repo = "entroly";
+    tag = "entroly-v${finalAttrs.version}";
+    hash = "sha256-T5hYoVW/h8kkJCfZPhNnoA4r23MdGQu2A1K+cPwhAGk=";
+  };
+
+  build-system = (
+    with rustPlatform;
+    [
+      cargoSetupHook
+      maturinBuildHook
+    ]
+  );
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    src = "${finalAttrs.src}/entroly-core";
+    pname = "${finalAttrs.pname}-vendor";
+    hash = "sha256-27POt6W2+ii8fCbp4pZhu3Z/M55xBIFOVsrNFvaZ10o=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/entroly-core";
+
+  postUnpack = ''
+    chmod -R u+w ${finalAttrs.sourceRoot}
+  '';
+
+  pythonImportsCheck = [ "entroly_core" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  enabledTestPaths = [ "${finalAttrs.src}/entroly-core/tests/" ];
+
+  enabledTests = [ "test" ];
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^entroly-v(.*)$"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Information-theoretic context optimization for AI coding agents";
+    homepage = "https://github.com/juyterman1000/entroly/entroly-core";
+    changelog = "https://github.com/juyterman1000/entroly/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.guelakais ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02eb2203c948..9c5e76d03be4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5725,6 +5725,9 @@ self: super: with self; {
     routerFeatures = true;
   };
 
+  entroly-core = callPackage ../development/python-modules/entroly-core { };
+
+
   entry-points-txt = callPackage ../development/python-modules/entry-points-txt { };
 
   entrypoint2 = callPackage ../development/python-modules/entrypoint2 { };
