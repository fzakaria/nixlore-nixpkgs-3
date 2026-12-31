From: "Dan" <danlvdan@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yq: 3.4.3 -> 4.4.5
Date: Thu, 31 Dec 2026 10:33:34 +0000
Message-ID: <609777.patch.9f2d86b3d00c@nixpkgs.nixlore.dev>
In-Reply-To: <609777@nixpkgs.nixlore.dev>
References: <609777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609777/commits/9f2d86b3d00c392c6682d22c3ca6ba4783ef7917
X-GitHub-Login: daanturo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/yq/default.nix | 15 +++-
 .../python-modules/yq/jq-path.patch           | 69 +++++++++++++++----
 2 files changed, 70 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/yq/default.nix b/pkgs/development/python-modules/yq/default.nix
index 22cbb09fd533..f1beb4a5d9e3 100644
--- a/pkgs/development/python-modules/yq/default.nix
+++ b/pkgs/development/python-modules/yq/default.nix
@@ -11,16 +11,18 @@
   replaceVars,
   tomlkit,
   xmltodict,
+  hatchling,
+  hatch-vcs,
 }:
 
 buildPythonPackage rec {
   pname = "yq";
-  version = "3.4.3";
+  version = "4.4.5";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ulhqGm8wz3BbL5IgZxLfIoHNMgKAIQ57e4Cty48lbjs=";
+    hash = "sha256-4XshqSfQSuM/YacoQ1G2mwpTm/tzuFKgSpB7ebzRXeI=";
   };
 
   patches = [
@@ -32,6 +34,8 @@ buildPythonPackage rec {
   build-system = [
     setuptools
     setuptools-scm
+    hatchling
+    hatch-vcs
   ];
 
   dependencies = [
@@ -45,6 +49,13 @@ buildPythonPackage rec {
 
   enabledTestPaths = [ "test/test.py" ];
 
+  disabledTests = [
+    # This failed test prevents building, upstream changed it after 4.4.5:
+    # https://github.com/kislyuk/yq/commit/899739ad93986fdf051e13190cd85afea59523c5.
+    # TODO: remove this omission at the next release update.
+    "test_yaml_merge_expansion_defense"
+  ];
+
   pythonImportsCheck = [ "yq" ];
 
   meta = {
diff --git a/pkgs/development/python-modules/yq/jq-path.patch b/pkgs/development/python-modules/yq/jq-path.patch
index bd2967b6ab02..d07520e922ec 100644
--- a/pkgs/development/python-modules/yq/jq-path.patch
+++ b/pkgs/development/python-modules/yq/jq-path.patch
@@ -1,26 +1,71 @@
 diff --git a/test/test.py b/test/test.py
-index db674a4..b6c797e 100755
+index 22e6505..db727df 100755
 --- a/test/test.py
 +++ b/test/test.py
-@@ -130,7 +130,7 @@ class TestYq(unittest.TestCase):
-                 tf2.seek(0)
-                 self.assertEqual(self.run_yq("", ["-y", arg, tf.name, self.fd_path(tf2)]), "1\n...\n")
+@@ -169,7 +169,7 @@ finally:
+                     return original_import(name, globals, locals, fromlist, level)
+ 
+                 with self.subTest(module=module, error=type(error).__name__), subprocess.Popen(
+-                    ["jq", "."], stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True
++                    ["@jq@", "."], stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True
+                 ) as jq, mock.patch("yq.subprocess.Popen", return_value=jq) as popen, mock.patch(
+                     "builtins.__import__", fail_import
+                 ):
+@@ -268,7 +268,7 @@ finally:
+             tty_input.isatty.return_value = True
+             self.assertEqual(self.run_yq(tty_input, ["-y", "-nf", query]), "null\n...\n")
+ 
+-    @unittest.skipUnless(b"--library-path" in subprocess.check_output(["jq", "--help"]), "jq library-path option")
++    @unittest.skipUnless(b"--library-path" in subprocess.check_output(["@jq@", "--help"]), "jq library-path option")
+     def test_jq_library_path(self):
+         with tempfile.TemporaryDirectory() as directory:
+             source = os.path.join(directory, "input.yml")
+@@ -288,7 +288,7 @@ finally:
+     def test_jq_version_short_option_clusters(self):
+         for flag in "-cV", "-Vc":
+             with self.subTest(flag=flag):
+-                expected = subprocess.run(["jq", flag], input=b"", capture_output=True, check=True)
++                expected = subprocess.run(["@jq@", flag], input=b"", capture_output=True, check=True)
+                 result = subprocess.run(self.yq_command(flag), input=b"", capture_output=True, timeout=5, check=True)
+                 self.assertEqual(result.stdout, expected.stdout)
+                 self.assertEqual(result.stderr, b"")
+@@ -300,7 +300,7 @@ finally:
+             self.run_yq("", ["--null-input", "."], expect_exit_codes={1})
+         self.assertTrue(run.call_args.kwargs["input_streams"][0].closed)
  
 -    @unittest.skipIf(subprocess.check_output(["jq", "--version"]) < b"jq-1.6", "Test options introduced in jq 1.6")
 +    @unittest.skipIf(subprocess.check_output(["@jq@", "--version"]) < b"jq-1.6", "Test options introduced in jq 1.6")
      def test_jq16_arg_passthrough(self):
          self.assertEqual(
              self.run_yq("{}", ["--indentless", "-y", ".a=$ARGS.positional", "--args", "a", "b"]), "a:\n- a\n- b\n"
+@@ -366,7 +366,7 @@ finally:
+         ):
+             with self.subTest(flags=flags):
+                 query = ".s, ."
+-                expected = subprocess.run(["jq", *flags, query], input=source, capture_output=True, check=True)
++                expected = subprocess.run(["@jq@", *flags, query], input=source, capture_output=True, check=True)
+                 result = subprocess.run(
+                     self.yq_command(*flags, query),
+                     input=source,
+@@ -417,7 +417,7 @@ finally:
+         with mock.patch("yq.subprocess.Popen", wraps=subprocess.Popen) as popen:
+             with self.assertRaises(SystemExit):
+                 yq(input_streams=[io.StringIO(json.dumps({}))], jq_args=args)
+-            self.assertEqual(popen.call_args.args[0], ["jq", *args])
++            self.assertEqual(popen.call_args.args[0], ["@jq@", *args])
+ 
+     def test_json_pull_parsing(self):
+         import json
 diff --git a/yq/__init__.py b/yq/__init__.py
-index 0ccb8e8..8342ff0 100644
+index 473c20d..8eedae1 100644
 --- a/yq/__init__.py
 +++ b/yq/__init__.py
-@@ -206,7 +206,7 @@ def yq(
-         # Notes: universal_newlines is just a way to induce subprocess to make stdin a text buffer and encode it for us;
-         # close_fds must be false for command substitution to work (yq . t.yml --slurpfile t <(yq . t.yml))
+@@ -566,7 +566,7 @@ def yq(
+         # Unbuffered jq output lets readers make progress with small documents.
+         # Keep inherited descriptors for command substitution (e.g. --slurpfile).
          jq = subprocess.Popen(
--            ["jq"] + list(jq_args),
-+            ["@jq@"] + list(jq_args),
+-            ["jq"]
++            ["@jq@"]
+             + (["--compact-output", "--monochrome-output", "--unbuffered"] if converting_output else [])
+             + list(jq_args),
              stdin=subprocess.PIPE,
-             stdout=subprocess.PIPE if converting_output else None,
-             close_fds=False,
