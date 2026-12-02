From: "fluffy-den" <louisquentin.pa.noe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.jurigged: init at 0.6.1
Date: Wed, 02 Dec 2026 21:09:50 +0000
Message-ID: <596806.patch.a6afa6dc4558@nixpkgs.nixlore.dev>
In-Reply-To: <596806@nixpkgs.nixlore.dev>
References: <596806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596806/commits/a6afa6dc45588895b92bcc54fdca87be7789f235
X-GitHub-Login: fluffy-den
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202210950.o2YXzPfcc2rDCNFbP3SahX95sWyRtGc0Qcu8LFilIkA@z>

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 .../python-modules/jurigged/default.nix       | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/jurigged/default.nix

diff --git a/pkgs/development/python-modules/jurigged/default.nix b/pkgs/development/python-modules/jurigged/default.nix
new file mode 100644
index 000000000000..c78873fba435
--- /dev/null
+++ b/pkgs/development/python-modules/jurigged/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+  blessed,
+  codefind,
+  ovld,
+  watchdog,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "jurigged";
+  version = "0.6.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "breuleux";
+    repo = "jurigged";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Gf3BDs+i3/xxGwTTD42nqSxPU4ztC+reW+IjoNLiZRc=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    blessed
+    codefind
+    ovld
+    watchdog
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # These tests are non-deterministically flaky under the build sandbox; the
+  # failing set observed is test_prerun, test_postrun and test_prerun_postrun.
+  # One rewrite is delivered twice as an inotify modified event, which
+  # upstream's mtime dedupe (src/jurigged/live.py:134) does not eliminate in
+  # the sandbox, so the prerun/postrun hooks fire twice and the exact counts
+  # asserted by these tests do not match. The remaining 175 tests still run and
+  # pass.
+  disabledTests = [
+    "test_prerun"
+    "test_postrun"
+    "test_prerun_postrun"
+  ];
+
+  pythonImportsCheck = [ "jurigged" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Live update of Python functions";
+    homepage = "https://github.com/breuleux/jurigged";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.fluffy-den ];
+    mainProgram = "jurigged";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2935cd87af9a..e86593e02395 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9180,6 +9180,8 @@ self: super: with self; {
 
   jupytext = callPackage ../development/python-modules/jupytext { };
 
+  jurigged = callPackage ../development/python-modules/jurigged { };
+
   justbackoff = callPackage ../development/python-modules/justbackoff { };
 
   justbases = callPackage ../development/python-modules/justbases { };
