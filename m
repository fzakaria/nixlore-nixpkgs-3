From: "Nicola Squartini" <tensor5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rudof: init at 0.3.56
Date: Wed, 23 Sep 2026 16:05:45 +0000
Message-ID: <566247.patch.ab516cb4e007@nixpkgs.nixlore.dev>
In-Reply-To: <566247@nixpkgs.nixlore.dev>
References: <566247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566247/commits/ab516cb4e0073bcd2b309ea72cef7e262544b3a7
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rudof/package.nix | 95 +++++++++++++++++++++++++++++++
 1 file changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/ru/rudof/package.nix

diff --git a/pkgs/by-name/ru/rudof/package.nix b/pkgs/by-name/ru/rudof/package.nix
new file mode 100644
index 000000000000..a56af34e1fee
--- /dev/null
+++ b/pkgs/by-name/ru/rudof/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  git,
+  installShellFiles,
+  ladybugdb,
+  nix-update-script,
+  openssl,
+
+  buildPackages,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rudof";
+  version = "0.3.56";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rudof-project";
+    repo = "rudof";
+    tag = finalAttrs.version;
+    hash = "sha256-ZqIfveXbrGgOrHxubdC15fKcFpF3x/HqNm/cU/8qg44=";
+  };
+
+  cargoHash = "sha256-IDHypZr8t95gCzVxeDA5EyOHmQALEtAHbI+hFkQyMRY=";
+
+  buildFeatures = [
+    "qlever"
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  cargoBuildFlags = [
+    "--config"
+    "profile.release.lto=true"
+    "--config"
+    "profile.release.strip=true"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    # Needed for rustemo-compiler crate
+    git
+  ];
+
+  # Needed for lbug crate
+  env = {
+    LBUG_INCLUDE_DIR = "${ladybugdb.dev}/include";
+    LBUG_LIBRARY_DIR = "${ladybugdb.lib}/lib";
+  };
+
+  postInstall =
+    let
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "${placeholder "out"}/bin/rudof-completions"
+        else
+          lib.getExe' buildPackages.rudof "rudof-completions";
+    in
+    ''
+      installShellCompletion --cmd ${finalAttrs.meta.mainProgram} \
+        --bash <(${exe} bash) \
+        --fish <(${exe} fish) \
+        --nushell <(${exe} nushell) \
+        --zsh <(${exe} zsh)
+
+      rm "$out/bin/rudof-completions"
+    '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "RDF and Knowledge Graphs processing tool";
+    homepage = "https://rudof-project.github.io/";
+    changelog = "https://github.com/rudof-project/rudof/releases/tag/${finalAttrs.version}";
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    maintainers = [ lib.maintainers.tensor5 ];
+    mainProgram = "rudof";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+      "aarch64-linux"
+    ];
+  };
+})
