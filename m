From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evcxr: added Maintainer, __structuredAttrs, strictDeps,functional jupyter-kernel
Date: Sun, 10 Aug 2025 21:32:01 +0000
Message-ID: <432632.patch.be9f85761a78@nixpkgs.nixlore.dev>
In-Reply-To: <432632@nixpkgs.nixlore.dev>
References: <432632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432632/commits/be9f85761a78d014eee8a18f57bb8fc881522d7b
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evcxr/package.nix | 81 ++++++++++++++++++++++++++++++-
 1 file changed, 79 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ev/evcxr/package.nix b/pkgs/by-name/ev/evcxr/package.nix
index a76afe1f7ac7..479a4f3d1705 100644
--- a/pkgs/by-name/ev/evcxr/package.nix
+++ b/pkgs/by-name/ev/evcxr/package.nix
@@ -12,6 +12,8 @@
   mold-unwrapped,
   rustc,
   nix-update-script,
+  python3,
+  runCommand,
 
   # On non-darwin, `mold` is the default linker, but it's broken on Darwin.
   withMold ? with stdenv.hostPlatform; isUnix && !isDarwin,
@@ -41,6 +43,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libiconv
   ];
 
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
   checkFlags = [
     # outdated rust-analyzer (disabled, upstream)
     # https://github.com/evcxr/evcxr/blob/fcdac75f49dcab3229524e671d4417d36c12130b/evcxr/tests/integration_tests.rs#L741
@@ -86,15 +92,86 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ${wrap "evcxr_jupyter"}
       rm $out/bin/testing_runtime
       rm $out/bin/print_performance_info
+
+      mkdir -p $out/share/jupyter/kernels/rust
+      cat > $out/share/jupyter/kernels/rust/kernel.json << EOF
+      {
+        "argv": [
+          "$out/bin/evcxr_jupyter",
+          "--control_file",
+          "{connection_file}"
+        ],
+        "display_name": "Rust",
+        "language": "rust",
+        "interrupt_mode": "message"
+      }
+      EOF
     '';
 
-  passthru.updateScript = nix-update-script { };
+  doInstallCheck = true;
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
+          nativeBuildInputs = with python3.pkgs; [
+            jupyter-client
+            nbclient
+            nbformat
+          ];
+        }
+        ''
+          export HOME=$TMPDIR
+
+          cat > test.py <<'PY'
+          import nbformat
+          from nbclient import NotebookClient
+
+          nb = nbformat.v4.new_notebook()
+          nb.metadata.kernelspec = {
+              "display_name": "Rust",
+              "language": "rust",
+              "name": "rust",
+          }
+          nb.cells = [nbformat.v4.new_code_cell('println!("{}", 2 + 3);')]
+
+          client = NotebookClient(nb, timeout=120, kernel_name="rust", resources={"metadata": {"path": "$TMPDIR"}})
+          client.execute()
+
+          outputs = nb.cells[0].outputs
+          text = ""
+          for o in outputs:
+              if "text" in o:
+                  t = o["text"]
+                  text += "".join(t) if isinstance(t, list) else t
+              if "data" in o:
+                  for v in o["data"].values():
+                      text += "".join(v) if isinstance(v, list) else str(v)
+          assert "5" in text, outputs
+          PY
+
+          JUPYTER_PATH=${finalAttrs.finalPackage}/share/jupyter python3 test.py
+          touch $out
+        '';
+
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Evaluation context for Rust";
     homepage = "https://github.com/evcxr/evcxr";
-    license = lib.licenses.asl20;
+    changelog = "https://github.com/evcxr/evcxr/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
     maintainers = with lib.maintainers; [
+      guelakais
       protoben
       ma27
     ];
