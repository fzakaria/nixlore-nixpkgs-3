From: "Shanmukha Sai Chinnam" <shanmukh02.ch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noca: init at 0.0.2
Date: Wed, 23 Dec 2026 15:35:53 +0000
Message-ID: <606519.patch.bf2e2c414cde@nixpkgs.nixlore.dev>
In-Reply-To: <606519@nixpkgs.nixlore.dev>
References: <606519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606519/commits/bf2e2c414cde77913e2d3793aa436b17952baf21
X-GitHub-Login: shanmukha-sai-chinnam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini Helium)
---
 pkgs/by-name/no/noca/package.nix | 55 ++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/no/noca/package.nix

diff --git a/pkgs/by-name/no/noca/package.nix b/pkgs/by-name/no/noca/package.nix
new file mode 100644
index 000000000000..e99465d17861
--- /dev/null
+++ b/pkgs/by-name/no/noca/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "noca";
+  version = "0.0.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "NOCA";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sljOQJglH+/R7Hx31aPel0XJRQwNTROaGrhWss/P/ho=";
+  };
+
+  vendorHash = "sha256-uYNBeAXXHFVmtfTRE6u4sMQlhN1cL+ampnFXmoyN9n0=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/NVIDIA/NOCA/internal/buildinfo.Version=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/NOCA $out/bin/noca
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI for NVIDIA-Labs Open Computer Agent (NOCA)";
+    homepage = "https://github.com/NVIDIA/NOCA";
+    changelog = "https://github.com/NVIDIA/NOCA/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+    mainProgram = "noca";
+  };
+})
