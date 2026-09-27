From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.dukpy: init at 0.6.0
Date: Sun, 27 Sep 2026 18:36:00 +0000
Message-ID: <567590.patch.6ee795995348@nixpkgs.nixlore.dev>
In-Reply-To: <567590@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590/commits/6ee795995348ab3e0a351c861f044321440c58bb
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927183600.OU0BK5ifBkSmu-oC4gVuNMBRcy8y6vY0M15g-NPYROc@z>

---
 .../python-modules/dukpy/default.nix          | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-aliases.nix             |  1 -
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 49 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/dukpy/default.nix

diff --git a/pkgs/development/python-modules/dukpy/default.nix b/pkgs/development/python-modules/dukpy/default.nix
new file mode 100644
index 000000000000..7772daa7f24e
--- /dev/null
+++ b/pkgs/development/python-modules/dukpy/default.nix
@@ -0,0 +1,45 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  mock,
+  pytestCheckHook,
+  setuptools,
+  webassets,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dukpy";
+  version = "0.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "amol-";
+    repo = "dukpy";
+    tag = finalAttrs.version;
+    hash = "sha256-BSgKu5sjWMGJt2zH2vHnWXGTRLxlX/+Dz2/lBTDJuWM=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    mock
+    pytestCheckHook
+    webassets
+  ];
+
+  preCheck = ''
+    rm -r dukpy
+  '';
+
+  pythonImportsCheck = [ "dukpy" ];
+
+  meta = {
+    description = "Simple JavaScript interpreter for Python";
+    homepage = "https://github.com/amol-/dukpy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ attila ];
+    mainProgram = "dukpy";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cddac4debbd9..a1b9a3547c45 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1412,6 +1412,8 @@ with pkgs;
 
   inherit (ocamlPackages) dune-release;
 
+  dukpy = with python3Packages; toPythonApplication dukpy;
+
   dune_2 = callPackage ../by-name/du/dune/package.nix {
     version = "2.9.3";
   };
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 9b7bb66772fc..72f9bbbef861 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -255,7 +255,6 @@ mapAliases {
   dragonfly = dragonfly2; # Added 2026-11-07
   duckduckgo-search = throw "duckduckgo-search was renamed to ddgs, use ddgs instead"; # added 2025-10-20
   duct-py = duct; # added 2026-10-13
-  dukpy = throw "'dukpy' was removed as the only consumer pyload-ng was removed"; # added 2026-03-21
   dynd = throw "'dynd' has been removed due to lack of maintenance"; # added 2026-03-24
   e3-testsuite = throw "e3-testsuite has been removed due to lack of maintenance"; # added 2026-11-17
   easyeda2ato = throw "easyeda2ato has been removed in favor of atopile-easyda2kicad"; # added 2025-06-08
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cdc115489fe4..0f52dc4f5984 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5442,6 +5442,8 @@ self: super: with self; {
 
   dufte = callPackage ../development/python-modules/dufte { };
 
+  dukpy = callPackage ../development/python-modules/dukpy { };
+
   dulwich = callPackage ../development/python-modules/dulwich { inherit (pkgs) gnupg; };
 
   dunamai = callPackage ../development/python-modules/dunamai { };
