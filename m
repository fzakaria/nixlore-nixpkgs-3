From: "Leo Vasanko" <git@vasanko.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.fastapi-vue-setup: init at 1.8.1
Date: Tue, 29 Dec 2026 02:55:43 +0000
Message-ID: <608785.patch.4bc7f2a1b469@nixpkgs.nixlore.dev>
In-Reply-To: <608785@nixpkgs.nixlore.dev>
References: <608785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608785/commits/4bc7f2a1b469114803684f9aead52d58afeaa88e
X-GitHub-Login: LeoVasanko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Kimi Code (Kimi k3.1-pro)
---
 .../fastapi-vue-setup/default.nix             | 65 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastapi-vue-setup/default.nix

diff --git a/pkgs/development/python-modules/fastapi-vue-setup/default.nix b/pkgs/development/python-modules/fastapi-vue-setup/default.nix
new file mode 100644
index 000000000000..12ec2ba4a6eb
--- /dev/null
+++ b/pkgs/development/python-modules/fastapi-vue-setup/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
+  hatchling,
+  hatch-vcs,
+
+  # dependencies
+  ruff,
+  tomlkit,
+  uv,
+
+  # tests
+  versionCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fastapi-vue-setup";
+  version = "1.8.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "LeoVasanko";
+    repo = "fastapi-vue-setup";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ekQTDiVwEygMX1Il4KmKZd/ieOpnlIc6Z2vvNWnleBo=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [ tomlkit ];
+
+  pythonRemoveDeps = [ "ruff" ];
+
+  # Prefer user's own uv and ruff for compat with their devenv; fallback to ours
+  makeWrapperArgs = [
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      ruff
+      uv
+    ])
+  ];
+
+  pythonImportsCheck = [ "fastapi_vue_setup" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  meta = {
+    description = "Tool for creating and updating full-stack FastAPI and Vue projects";
+    homepage = "https://vasanko.com/coders/fullstack";
+    license = lib.licenses.publicDomain;
+    maintainers = with lib.maintainers; [ LeoVasanko ];
+    mainProgram = "fastapi-vue-setup";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2fd4946296e6..93cde075ae7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1823,6 +1823,8 @@ with pkgs;
 
   fabric = with python3Packages; toPythonApplication fabric;
 
+  fastapi-vue-setup = with python3Packages; toPythonApplication fastapi-vue-setup;
+
   bsd-fingerd = bsd-finger.override {
     buildProduct = "daemon";
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 15bc164f07d6..7df22a59233f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6100,6 +6100,8 @@ self: super: with self; {
 
   fastapi-vue = callPackage ../development/python-modules/fastapi-vue { };
 
+  fastapi-vue-setup = callPackage ../development/python-modules/fastapi-vue-setup { };
+
   fastavro = callPackage ../development/python-modules/fastavro { };
 
   fastbencode = callPackage ../development/python-modules/fastbencode { };
