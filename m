From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evcxr: added Maintainer, __structuredAttrs, strictDeps,functional jupyter-kernel
Date: Sun, 10 Aug 2025 21:32:01 +0000
Message-ID: <432632.patch.6fd9e86be4d4@nixpkgs.nixlore.dev>
In-Reply-To: <432632@nixpkgs.nixlore.dev>
References: <432632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432632/commits/6fd9e86be4d45ad9f2d8e535ac4627ad056f0a54
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evcxr/kernel.json | 10 +++++
 pkgs/by-name/ev/evcxr/package.nix | 66 ++++++++++++++++++++++++++-----
 pkgs/by-name/ev/evcxr/test.py     | 26 ++++++++++++
 3 files changed, 93 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/ev/evcxr/kernel.json
 create mode 100644 pkgs/by-name/ev/evcxr/test.py

diff --git a/pkgs/by-name/ev/evcxr/kernel.json b/pkgs/by-name/ev/evcxr/kernel.json
new file mode 100644
index 000000000000..71216b4261e7
--- /dev/null
+++ b/pkgs/by-name/ev/evcxr/kernel.json
@@ -0,0 +1,10 @@
+{
+  "argv": [
+    "$out/bin/evcxr_jupyter",
+    "--control_file",
+    "{connection_file}"
+  ],
+  "display_name": "Rust",
+  "language": "rust",
+  "interrupt_mode": "message"
+}
diff --git a/pkgs/by-name/ev/evcxr/package.nix b/pkgs/by-name/ev/evcxr/package.nix
index a76afe1f7ac7..a6695a0c0a10 100644
--- a/pkgs/by-name/ev/evcxr/package.nix
+++ b/pkgs/by-name/ev/evcxr/package.nix
@@ -3,20 +3,29 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
+
+  # nativeBuildInputs
+  cmake,
   makeWrapper,
   pkg-config,
-  cmake,
+
+  # buildInputs
   libiconv,
+
+  # binPath
   cargo,
   gcc,
-  mold-unwrapped,
   rustc,
-  nix-update-script,
 
   # On non-darwin, `mold` is the default linker, but it's broken on Darwin.
+  mold-unwrapped,
   withMold ? with stdenv.hostPlatform; isUnix && !isDarwin,
-}:
 
+  #passthru
+  nix-update-script,
+  python3Packages,
+  runCommand,
+}:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "evcxr";
   version = "0.23.0";
@@ -24,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "evcxr";
     repo = "evcxr";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     sha256 = "sha256-46ViRBLN+dkrMwxvKKfyW03e/DcFz3chyY/Qng2go+A=";
   };
 
@@ -33,14 +42,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env.RUST_SRC_PATH = "${rustPlatform.rustLibSrc}";
 
   nativeBuildInputs = [
-    pkg-config
-    makeWrapper
     cmake
+    makeWrapper
+    pkg-config
   ];
+
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     libiconv
   ];
 
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
   checkFlags = [
     # outdated rust-analyzer (disabled, upstream)
     # https://github.com/evcxr/evcxr/blob/fcdac75f49dcab3229524e671d4417d36c12130b/evcxr/tests/integration_tests.rs#L741
@@ -86,15 +100,49 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ${wrap "evcxr_jupyter"}
       rm $out/bin/testing_runtime
       rm $out/bin/print_performance_info
+
+      mkdir -p $out/share/jupyter/kernels/rust
+      cp ${./kernel.json} $out/share/jupyter/kernels/rust/kernel.json
     '';
 
-  passthru.updateScript = nix-update-script { };
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+    test -x "$out/bin/evcxr_jupyter"
+    runHook postInstallCheck
+  '';
+
+  passthru = {
+    tests.notebook =
+      runCommand "evcxr-jupyter-notebook-test"
+        {
+          nativeBuildInputs = with python3Packages; [
+            jupyter-client
+            nbclient
+            nbformat
+          ];
+        }
+        ''
+          export HOME=$TMPDIR
+
+          JUPYTER_PATH=${finalAttrs.finalPackage}/share/jupyter python3 ${./test.py}
+          touch $out
+        '';
+
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Evaluation context for Rust";
     homepage = "https://github.com/evcxr/evcxr";
-    license = lib.licenses.asl20;
+    changelog = "https://github.com/evcxr/evcxr/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
     maintainers = with lib.maintainers; [
+      guelakais
       protoben
       ma27
     ];
diff --git a/pkgs/by-name/ev/evcxr/test.py b/pkgs/by-name/ev/evcxr/test.py
new file mode 100644
index 000000000000..0e0d9ccc5e3b
--- /dev/null
+++ b/pkgs/by-name/ev/evcxr/test.py
@@ -0,0 +1,26 @@
+import nbformat
+from nbclient import NotebookClient
+
+nb = nbformat.v4.new_notebook()
+nb.metadata.kernelspec = {
+    "display_name": "Rust",
+    "language": "rust",
+    "name": "rust",
+}
+nb.cells = [nbformat.v4.new_code_cell('println!("{}", 2 + 3);')]
+
+client = NotebookClient(
+    nb, timeout=120, kernel_name="rust", resources={"metadata": {"path": "$TMPDIR"}}
+)
+client.execute()
+
+outputs = nb.cells[0].outputs
+text = ""
+for o in outputs:
+    if "text" in o:
+        t = o["text"]
+        text += "".join(t) if isinstance(t, list) else t
+    if "data" in o:
+        for v in o["data"].values():
+            text += "".join(v) if isinstance(v, list) else str(v)
+assert "5" in text, outputs
