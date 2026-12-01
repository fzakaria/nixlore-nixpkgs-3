From: "Simon Andrews" <simon-andrews@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.harlequin-snowflake: init at 0.1.0
Date: Tue, 01 Dec 2026 17:20:44 +0000
Message-ID: <596192.patch.ecd8b5ffe4e8@nixpkgs.nixlore.dev>
In-Reply-To: <596192@nixpkgs.nixlore.dev>
References: <596192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596192/commits/ecd8b5ffe4e82184588e616d405a30e355ff1666
X-GitHub-Login: simon-andrews
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../harlequin-snowflake/default.nix           | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/harlequin-snowflake/default.nix

diff --git a/pkgs/development/python-modules/harlequin-snowflake/default.nix b/pkgs/development/python-modules/harlequin-snowflake/default.nix
new file mode 100644
index 000000000000..a21237da2f9a
--- /dev/null
+++ b/pkgs/development/python-modules/harlequin-snowflake/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pandas,
+  snowflake-connector-python,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "harlequin-snowflake";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tconbeer";
+    repo = "harlequin-snowflake";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-K4O29idbsFZuditnqO9S9br36qxGBdFIGnMlMi4tLmA=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  pythonRemoveDeps = [
+    # circular dependency
+    "harlequin"
+  ];
+  pythonRelaxDeps = [
+    "pandas"
+    "snowflake-connector-python"
+  ];
+  dependencies = [
+    pandas
+    snowflake-connector-python
+  ]
+  ++ snowflake-connector-python.optional-dependencies.pandas;
+
+  # Circular dependency with harlequin
+  doCheck = false;
+
+  meta = {
+    description = "Harlequin adapter for Snowflake";
+    homepage = "https://github.com/tconbeer/harlequin-snowflake";
+    changelog = "https://github.com/tconbeer/harlequin-snowflake/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ simon-andrews ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 61399e0c398d..e10b4d1d173d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7669,6 +7669,8 @@ self: super: with self; {
 
   harlequin-postgres = callPackage ../development/python-modules/harlequin-postgres { };
 
+  harlequin-snowflake = callPackage ../development/python-modules/harlequin-snowflake { };
+
   hass-client = callPackage ../development/python-modules/hass-client { };
 
   hass-nabucasa = callPackage ../development/python-modules/hass-nabucasa { };
