From: "Alejandro Pinar Ruiz" <alejandropinarruiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dbterm: init at 0.15.0
Date: Thu, 24 Dec 2026 18:08:10 +0000
Message-ID: <606985.patch.7a9671c16368@nixpkgs.nixlore.dev>
In-Reply-To: <606985@nixpkgs.nixlore.dev>
References: <606985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606985/commits/7a9671c16368bc7fd6c95ff94bdaa0cf62de5814
X-GitHub-Login: pinarruiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbterm/package.nix | 49 ++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/db/dbterm/package.nix

diff --git a/pkgs/by-name/db/dbterm/package.nix b/pkgs/by-name/db/dbterm/package.nix
new file mode 100644
index 000000000000..953a78f2e744
--- /dev/null
+++ b/pkgs/by-name/db/dbterm/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "dbterm";
+  version = "0.15.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "shreyam1008";
+    repo = "dbterm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-odVyHMcRqJNinXQ0UQK/lFQD3lXNXOpx/DqAFfisLP4=";
+  };
+
+  vendorHash = "sha256-w/MhLA/X04aCfSasi1xu43IKZ4JBUVoFXlkCUbV1YpY=";
+
+  subPackages = [ "cmd/dbterm" ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Keyboard-first terminal database explorer and SQL client";
+    homepage = "https://github.com/shreyam1008/dbterm";
+    changelog = "https://github.com/shreyam1008/dbterm/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pinarruiz ];
+    mainProgram = "dbterm";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
