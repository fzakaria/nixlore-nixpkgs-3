From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.kicad-sch-api: init at 0.5.6
Date: Mon, 21 Dec 2026 22:05:19 +0000
Message-ID: <605735.patch.489255ab7df6@nixpkgs.nixlore.dev>
In-Reply-To: <605735@nixpkgs.nixlore.dev>
References: <605735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605735/commits/489255ab7df6aea69714c88580172e7ea1be9580
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221220519.M6vF3cyCuUCIxEURbeg5c4JfklEkgk4Fpw6ObdYzSDA@z>

Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
---
 .../python-modules/kicad-sch-api/default.nix  | 74 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 ++
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/kicad-sch-api/default.nix

diff --git a/pkgs/development/python-modules/kicad-sch-api/default.nix b/pkgs/development/python-modules/kicad-sch-api/default.nix
new file mode 100644
index 000000000000..34e1e5c23135
--- /dev/null
+++ b/pkgs/development/python-modules/kicad-sch-api/default.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  jinja2,
+  mcp,
+  pydantic,
+  sexpdata,
+  kicad,
+  pytestCheckHook,
+  pytest-cov-stub,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "kicad-sch-api";
+  version = "0.5.6";
+  pyproject = true;
+
+  # Upstream stopped tagging releases after v0.5.4, despite declaring the
+  # practice fixed in:
+  # https://github.com/circuit-synth/kicad-sch-api/issues/4
+  src = fetchPypi {
+    pname = "kicad_sch_api";
+    inherit (finalAttrs) version;
+    hash = "sha256-8AH6/98XRdelLpBja+K8SuNGOQlJH/+fnUD+H3hC024=";
+  };
+
+  # Besides the library, the distribution installs a generically named
+  # top-level mcp_server module, which would collide in a Python environment
+  # and needs fastmcp, which is broken since mcp 2.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"kicad_sch_api*", "mcp_server*"' '"kicad_sch_api*"'
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    jinja2
+    mcp
+    pydantic
+    sexpdata
+  ];
+
+  pythonRemoveDeps = [ "fastmcp" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    writableTmpDirAsHomeHook
+  ];
+
+  env.KICAD_SYMBOL_DIR = "${kicad.libraries.symbols}/share/kicad/symbols";
+
+  disabledTests = [
+    # Compares generated output against a reference schematic produced with an
+    # older symbol library release, which ordered symbol properties differently.
+    "test_two_resistors_remove_one_matches_single"
+  ];
+
+  pythonImportsCheck = [
+    "kicad_sch_api"
+  ];
+
+  meta = {
+    description = "KiCad schematic manipulation library with exact format preservation";
+    homepage = "https://pypi.org/project/kicad-sch-api/";
+    changelog = "https://github.com/circuit-synth/kicad-sch-api/blob/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4cb297ca1033..cd3383bdf648 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9434,6 +9434,12 @@ self: super: with self; {
 
   kicad-python = callPackage ../development/python-modules/kicad-python { };
 
+  kicad-sch-api = callPackage ../development/python-modules/kicad-sch-api {
+    # The python set's own kicad attribute is just KiCad's source, without the
+    # symbol libraries the tests need.
+    inherit (pkgs) kicad;
+  };
+
   kicadcliwrapper = callPackage ../development/python-modules/kicadcliwrapper { };
 
   kinparse = callPackage ../development/python-modules/kinparse { };
