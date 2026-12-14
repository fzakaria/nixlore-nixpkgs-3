From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mink-idl-compiler: init at 1.0.1
Date: Mon, 14 Dec 2026 19:56:40 +0000
Message-ID: <602453.patch.c4b679c7f93d@nixpkgs.nixlore.dev>
In-Reply-To: <602453@nixpkgs.nixlore.dev>
References: <602453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602453/commits/c4b679c7f93d54f1c70c08b3242ac30846a2d632
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 pkgs/by-name/mi/mink-idl-compiler/package.nix | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/mi/mink-idl-compiler/package.nix

diff --git a/pkgs/by-name/mi/mink-idl-compiler/package.nix b/pkgs/by-name/mi/mink-idl-compiler/package.nix
new file mode 100644
index 000000000000..d20a21862dac
--- /dev/null
+++ b/pkgs/by-name/mi/mink-idl-compiler/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mink-idl-compiler";
+  version = "1.0.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "qualcomm";
+    repo = "mink-idl-compiler";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dPPSgI83XuiFOvmWfUkxsTXHjNNgJ+oknFI6+HlLkJM=";
+  };
+
+  cargoHash = "sha256-6WHHyOEHMimOeeSfMPyIpEJ6Yv+kk5RUb9uGMNGBiO0=";
+  cargoBuildFlags = [
+    "--package"
+    "idlc"
+  ];
+
+  doCheck = true;
+  cargoTestFlags = [ "--workspace" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Compiler for Qualcomm Mink interface definitions";
+    homepage = "https://github.com/qualcomm/mink-idl-compiler";
+    changelog = "https://github.com/qualcomm/mink-idl-compiler/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ dmfrpro ];
+    platforms = lib.platforms.unix;
+    mainProgram = "idlc";
+  };
+})
