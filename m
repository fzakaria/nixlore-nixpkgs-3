From: "Nick Sweeting" <git@sweeting.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] papers-dl: init at 0.0.26
Date: Thu, 17 Dec 2026 11:13:27 +0000
Message-ID: <603641.patch.f17574e5b90b@nixpkgs.nixlore.dev>
In-Reply-To: <603641@nixpkgs.nixlore.dev>
References: <603641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603641/commits/f17574e5b90bd6451f4d4c3c8d6c53082620ea3a
X-GitHub-Login: pirate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217111327.7L1fsi9cWRiJpMC4Y14SkOlsjTBrzeHMch15jrkSxEk@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/pa/papers-dl/package.nix | 47 +++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/pa/papers-dl/package.nix

diff --git a/pkgs/by-name/pa/papers-dl/package.nix b/pkgs/by-name/pa/papers-dl/package.nix
new file mode 100644
index 000000000000..84e975f980d5
--- /dev/null
+++ b/pkgs/by-name/pa/papers-dl/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  versionCheckHook,
+}:
+python3Packages.buildPythonApplication {
+  pname = "papers-dl";
+  version = "0.0.26";
+  pyproject = true;
+
+  # The maintained fork includes open access providers and removes legacy PDF dependency pins.
+  src = fetchFromGitHub {
+    owner = "pirate";
+    repo = "papers-dl";
+    rev = "ee9cc9e715af8300caddf69cc3e98564e13615ee";
+    hash = "sha256-M5XYKGp05NcxdD/xm/W0pz9iqY5psk8GdeYuYoXe+Eo=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+  dependencies = with python3Packages; [
+    aiohttp
+    beautifulsoup4
+    loguru
+    pymupdf
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  # Provider integration tests contact live publishers. Run the local PDF and CLI tests in the sandbox.
+  installCheckPhase = ''
+    runHook preInstallCheck
+    PYTHONPATH="src:$PYTHONPATH" ${python3Packages.python.interpreter} -m unittest \
+      tests.test_cli tests.test_parse \
+      tests.test_open_access.TestOpenAccessCLI.test_embedded_title_without_a_doi \
+      tests.test_open_access.TestOpenAccessCLI.test_title_rename_preserves_pdf_bytes_and_output_directory \
+      tests.test_open_access.TestOpenAccessCLI.test_long_titles_keep_distinct_complete_pdfs_in_portable_filenames
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Find and download scientific papers by DOI, arXiv ID or URL";
+    homepage = "https://github.com/pirate/papers-dl";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.pirate ];
+    mainProgram = "papers-dl";
+  };
+}
