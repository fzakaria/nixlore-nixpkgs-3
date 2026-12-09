From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.kovidgoyal-langtool: init at 1.3.0
Date: Wed, 09 Dec 2026 06:20:43 +0000
Message-ID: <599705.patch.5c93a8888a79@nixpkgs.nixlore.dev>
In-Reply-To: <599705@nixpkgs.nixlore.dev>
References: <599705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599705/commits/5c93a8888a7999d1086f87240a25beb855ab7f80
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A new dependent of calibre

Co-Authored-By: Vegard Bieker Matthey <VegardMatthey@protonmail.com>
---
 .../kovidgoyal-langtool/default.nix           | 90 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/development/python-modules/kovidgoyal-langtool/default.nix

diff --git a/pkgs/development/python-modules/kovidgoyal-langtool/default.nix b/pkgs/development/python-modules/kovidgoyal-langtool/default.nix
new file mode 100644
index 000000000000..ccd0fe519c32
--- /dev/null
+++ b/pkgs/development/python-modules/kovidgoyal-langtool/default.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchMavenArtifact,
+
+  setuptools,
+  writableTmpDirAsHomeHook,
+  languagetool,
+  unzip,
+  lxml,
+  regex,
+  pytestCheckHook,
+  pytest-xdist,
+}:
+
+let
+  catalan-pos-dict = fetchMavenArtifact {
+    groupId = "org.softcatala";
+    artifactId = "catalan-pos-dict";
+    version = "3.3";
+    hash = "sha256-5fMqrdGFLo5EKBBhHYmQbAY2mpTSpiwaFC6z6PW9ovE=";
+  };
+in
+
+buildPythonPackage (finalAttrs: {
+  pname = "kovidgoyal-langtool";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kovidgoyal";
+    repo = "langtool";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wtPn0zhXjzNCFkvzztJhyX2Ymhuef+N04aeFrSEM5t0=";
+  };
+
+  # Causes it to actually fail if it doesn't build the static rule tables, which are
+  # required for calibre, and speeds things up by 2x apparently
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail \
+        "env=dict(os.environ, PYTHONHASHSEED='0'))" \
+        "env=dict(os.environ, PYTHONHASHSEED='0'), check=True)"
+  '';
+
+  # Get catalan and german extra dictionary files needed to build static rule tables
+  preBuild = ''
+    mkdir -p $HOME/.cache/langtool/dictionaries-v1/jars
+    cp -r ${languagetool}/share/org/languagetool/resource/* $HOME/.cache/langtool/dictionaries-v1/
+    chmod -R +w $HOME/.cache/langtool/dictionaries-v1/ca
+    unzip -n ${catalan-pos-dict.jar} -d $TMP/catalan-pos-dict
+    cp -r $TMP/catalan-pos-dict/org/languagetool/resource/* $HOME/.cache/langtool/dictionaries-v1/
+  '';
+
+  build-system = [ setuptools ];
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+    languagetool
+    unzip
+  ];
+
+  dependencies = [
+    lxml
+    regex
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-xdist
+  ];
+
+  disabledTests = [
+    # Both of these tests look for extra files in the cache. We gather a minimum set of files
+    # needed for compilation in the cache, but not an entire cache to allow testing of all languages
+    "test_same_results_with_and_without_cache"
+    "test_java_rules"
+  ];
+
+  meta = {
+    homepage = "https://pypi.org/project/kovidgoyal-langtool";
+    changelog = "https://github.com/kovidgoyal/langtool/releases/tag/v${finalAttrs.version}";
+    description = "Grammar and style checking based on LanguageTool rules, ported to Python with a C extension";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [
+      sempiternal-aurora
+      ar4m1s
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02eb2203c948..755946907b5d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9491,6 +9491,8 @@ self: super: with self; {
 
   kotsu = callPackage ../development/python-modules/kotsu { };
 
+  kovidgoyal-langtool = callPackage ../development/python-modules/kovidgoyal-langtool { };
+
   krakenex = callPackage ../development/python-modules/krakenex { };
 
   krb5 = callPackage ../development/python-modules/krb5 { krb5-c = pkgs.krb5; };
