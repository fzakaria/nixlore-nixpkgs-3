From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ghidra-extensions.kuna: init at 1.1000
Date: Sun, 27 Dec 2026 15:53:11 +0000
Message-ID: <608110.patch.da42cd810970@nixpkgs.nixlore.dev>
In-Reply-To: <608110@nixpkgs.nixlore.dev>
References: <608110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608110/commits/da42cd810970595bb9098a3e42e0f0834c872ea2
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/gh/ghidra/extensions.nix         |  3 ++
 .../gh/ghidra/extensions/kuna/default.nix     | 52 +++++++++++++++++++
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghidra/extensions/kuna/default.nix

diff --git a/pkgs/by-name/gh/ghidra/extensions.nix b/pkgs/by-name/gh/ghidra/extensions.nix
index 8f6c203870d0..74562c865cfb 100644
--- a/pkgs/by-name/gh/ghidra/extensions.nix
+++ b/pkgs/by-name/gh/ghidra/extensions.nix
@@ -3,6 +3,7 @@
   newScope,
   callPackage,
   ghidra,
+  kuna,
 }:
 
 lib.makeScope newScope (self: {
@@ -29,6 +30,8 @@ lib.makeScope newScope (self: {
 
   kaiju = self.callPackage ./extensions/kaiju { };
 
+  kuna = self.callPackage ./extensions/kuna { inherit kuna; };
+
   lightkeeper = self.callPackage ./extensions/lightkeeper { };
 
   machinelearning = self.callPackage ./extensions/machinelearning { inherit ghidra; };
diff --git a/pkgs/by-name/gh/ghidra/extensions/kuna/default.nix b/pkgs/by-name/gh/ghidra/extensions/kuna/default.nix
new file mode 100644
index 000000000000..d9b168a42db0
--- /dev/null
+++ b/pkgs/by-name/gh/ghidra/extensions/kuna/default.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  rustPlatform,
+  buildGhidraExtension,
+  kuna,
+}:
+let
+  ghidraPlatforms = {
+    x86_64-linux = "linux_x86_64";
+    aarch64-linux = "linux_arm_64";
+    aarch64-darwin = "mac_arm_64";
+  };
+
+  backend = rustPlatform.buildRustPackage {
+    pname = "kuna-ghidra";
+    inherit (kuna)
+      version
+      src
+      cargoDeps
+      cargoRoot
+      buildAndTestSubdir
+      ;
+
+    env.KUNA_VERSION = kuna.version;
+    cargoBuildFlags = [
+      "-p"
+      "kuna-ghidra"
+    ];
+    doCheck = false;
+    meta.mainProgram = "kuna_ghidra";
+  };
+in
+buildGhidraExtension (finalAttrs: {
+  pname = "kuna-decompiler";
+  inherit (kuna) version src;
+  sourceRoot = "${kuna.src.name}/integrations/ghidra/KunaDecompiler";
+
+  preBuild = ''
+    # The plugin resolves its backend by the upstream Gradle module name.
+    substituteInPlace settings.gradle \
+      --replace-fail 'rootProject.name = "${finalAttrs.pname}"' ""
+
+    install -Dm755 ${backend}/bin/kuna_ghidra \
+      os/${ghidraPlatforms.${stdenv.hostPlatform.system}}/kuna_ghidra
+  '';
+
+  meta = {
+    description = "Alternative native decompiler backend for Ghidra";
+    inherit (kuna.meta) homepage license maintainers;
+    platforms = builtins.attrNames ghidraPlatforms;
+  };
+})
