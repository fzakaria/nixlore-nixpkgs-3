From: "fluffy-den" <louisquentin.pa.noe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyrenderdocapp: init at 0.1.5
Date: Wed, 02 Dec 2026 21:10:21 +0000
Message-ID: <596809.patch.3cb3c770f1e3@nixpkgs.nixlore.dev>
In-Reply-To: <596809@nixpkgs.nixlore.dev>
References: <596809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596809/commits/3cb3c770f1e35fd789865d1035b6b80991fb0aa9
X-GitHub-Login: fluffy-den
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202211021.WQCRgLMekP_czo4iB5jaCrotmEME6AIOBpSfvvP5YQg@z>

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 .../python-modules/pyrenderdocapp/default.nix | 80 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyrenderdocapp/default.nix

diff --git a/pkgs/development/python-modules/pyrenderdocapp/default.nix b/pkgs/development/python-modules/pyrenderdocapp/default.nix
new file mode 100644
index 000000000000..21f028164479
--- /dev/null
+++ b/pkgs/development/python-modules/pyrenderdocapp/default.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  nix-update-script,
+  python,
+  renderdoc,
+  runCommand,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyrenderdocapp";
+  version = "0.1.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "space928";
+    repo = "pyRenderdocApp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dK5ZEyaUmYqcwDGMnSY523ZaXlvpr1MJ+29vjxE+kkU=";
+  };
+
+  build-system = [ hatchling ];
+
+  buildInputs = [ renderdoc ];
+
+  postPatch = ''
+    # Drop the bundled RenderDoc libraries; nixpkgs provides renderdoc.
+    rm -f \
+      pyRenderdocApp/lib/librenderdoc.so \
+      pyRenderdocApp/lib/renderdoc.dll \
+      pyRenderdocApp/lib/renderdoc_64.dll
+  '';
+
+  postInstall = ''
+    libDir="$out/${python.sitePackages}/pyRenderdocApp/lib"
+
+    mkdir -p "$libDir"
+
+    ln -s \
+      "${renderdoc}/lib/librenderdoc.so" \
+      "$libDir/librenderdoc.so"
+  '';
+
+  # No automated test suite: upstream only ships a top-level manual smoke
+  # script (test.py) which drives a live RenderDoc session and is not
+  # pytest-collectable.
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "pyRenderdocApp"
+    "pyRenderdocApp.renderdoc_api"
+    "pyRenderdocApp.renderdoc_enums"
+  ];
+
+  passthru = {
+    tests.api-version =
+      runCommand "pyrenderdocapp-api-version"
+        {
+          nativeBuildInputs = [
+            (python.withPackages (_: [ finalAttrs.finalPackage ]))
+          ];
+        }
+        ''
+          python -c "from pyRenderdocApp import load_render_doc; print(load_render_doc().get_api_version())" > $out
+          grep -qF "(1, 7, 0)" $out
+        '';
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Python ctypes wrapper for the RenderDoc in-application API";
+    homepage = "https://github.com/space928/pyRenderdocApp";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.fluffy-den ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6b547a49a506..bacc0867a839 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16327,6 +16327,8 @@ self: super: with self; {
     inherit (pkgs) mesa;
   };
 
+  pyrenderdocapp = callPackage ../development/python-modules/pyrenderdocapp { };
+
   pyrepetierng = callPackage ../development/python-modules/pyrepetierng { };
 
   pyreqwest = callPackage ../development/python-modules/pyreqwest { zstd-c = pkgs.zstd; };
