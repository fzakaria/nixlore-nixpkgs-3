From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickable-ut: Rename from clickable
Date: Sun, 27 Dec 2026 14:53:49 +0000
Message-ID: <608083.patch.bf0b38b26bf2@nixpkgs.nixlore.dev>
In-Reply-To: <608083@nixpkgs.nixlore.dev>
References: <608083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608083/commits/bf0b38b26bf2343f1eb8d72d2a0873c441ac7a05
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the failure from pythonMetadataCheckHook.

Project names for this and the underlying tech are Clickable and Click respectively, but
these conflict with projects that are younger and did not care for naming conflicts...
---
 pkgs/by-name/cl/clickable-ut/package.nix | 64 ++++++++++++++++++++++++
 pkgs/by-name/cl/clickable/package.nix    | 64 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 3 files changed, 65 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/cl/clickable-ut/package.nix
 delete mode 100644 pkgs/by-name/cl/clickable/package.nix

diff --git a/pkgs/by-name/cl/clickable-ut/package.nix b/pkgs/by-name/cl/clickable-ut/package.nix
new file mode 100644
index 000000000000..14e1e3a75bda
--- /dev/null
+++ b/pkgs/by-name/cl/clickable-ut/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  fetchFromGitLab,
+  gitUpdater,
+  python3Packages,
+  stdenv,
+  docker,
+  git,
+  which,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "clickable-ut";
+  version = "8.10.0";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "clickable";
+    repo = "clickable";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-OCwGaV4IsX2Tcd8vcCZ+hYrCHuq9ADm3O81UdH3roAA=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    cookiecutter
+    requests
+    pyyaml
+    jsonschema
+    argcomplete
+    watchdog
+  ];
+
+  nativeCheckInputs = [
+    docker
+    git
+    python3Packages.pytestCheckHook
+    which
+  ];
+
+  disabledTests = [
+    # Requires running docker daemon
+    "TestTemplates"
+
+    # Expects /tmp to exist and not be a symlink
+    # https://gitlab.com/clickable/clickable/-/issues/479
+    "TestReviewCommand and test_run and not test_run_with_path_arg"
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "Build system for Ubuntu Touch apps";
+    mainProgram = "clickable";
+    homepage = "https://clickable-ut.dev";
+    changelog = "https://clickable-ut.dev/en/latest/changelog.html#changes-in-v${
+      lib.strings.replaceStrings [ "." ] [ "-" ] finalAttrs.version
+    }";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ilyakooo0 ];
+    teams = [ lib.teams.lomiri ];
+  };
+})
diff --git a/pkgs/by-name/cl/clickable/package.nix b/pkgs/by-name/cl/clickable/package.nix
deleted file mode 100644
index 251160916c89..000000000000
--- a/pkgs/by-name/cl/clickable/package.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  fetchFromGitLab,
-  gitUpdater,
-  python3Packages,
-  stdenv,
-  docker,
-  git,
-  which,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "clickable";
-  version = "8.10.0";
-  pyproject = true;
-
-  src = fetchFromGitLab {
-    owner = "clickable";
-    repo = "clickable";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-OCwGaV4IsX2Tcd8vcCZ+hYrCHuq9ADm3O81UdH3roAA=";
-  };
-
-  build-system = [ python3Packages.setuptools ];
-
-  dependencies = with python3Packages; [
-    cookiecutter
-    requests
-    pyyaml
-    jsonschema
-    argcomplete
-    watchdog
-  ];
-
-  nativeCheckInputs = [
-    docker
-    git
-    python3Packages.pytestCheckHook
-    which
-  ];
-
-  disabledTests = [
-    # Requires running docker daemon
-    "TestTemplates"
-
-    # Expects /tmp to exist and not be a symlink
-    # https://gitlab.com/clickable/clickable/-/issues/479
-    "TestReviewCommand and test_run and not test_run_with_path_arg"
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
-
-  meta = {
-    description = "Build system for Ubuntu Touch apps";
-    mainProgram = "clickable";
-    homepage = "https://clickable-ut.dev";
-    changelog = "https://clickable-ut.dev/en/latest/changelog.html#changes-in-v${
-      lib.strings.replaceStrings [ "." ] [ "-" ] finalAttrs.version
-    }";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ ilyakooo0 ];
-    teams = [ lib.teams.lomiri ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ff63e970d487..c67b35c051aa 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -617,6 +617,7 @@ mapAliases {
   clerk = throw "'clerk' has been removed as the upstream repository has been archived"; # Added 2026-09-21
   cli-visualizer = throw "'cli-visualizer' has been removed as the upstream repository is gone"; # Added 2025-06-05
   cliairplay = throw "'cliairplay' has been removed because Music-Assistant switched fully to airplay-cli"; # Added 2026-07-31
+  clickable = warnAlias "'clickable' has been renamed to 'clickable-ut', to match with the name attribute in its setup.py." clickable-ut; # Added 2026-12-27
   clima = throw "'clima' has been removed, as it has been unmaintained upstream since December 2024, use glow instead"; # Added 2026-01-01
   clipbuzz = throw "clipbuzz has been removed, as it does not build with supported Zig versions"; # Added 2025-08-09
   clipgrab = throw "'clipgrab' has been removed, as it was unmaintained in nixpkgs since 2022 and depended on vulnerable qt5 webengine."; # Added 2026-02-11
