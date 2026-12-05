From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freehand: init at 0.2.1
Date: Sat, 05 Dec 2026 20:42:42 +0000
Message-ID: <598095.patch.31a8f5e7c831@nixpkgs.nixlore.dev>
In-Reply-To: <598095@nixpkgs.nixlore.dev>
References: <598095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598095/commits/31a8f5e7c831bb3f50bba2b5609cbdfc1499cac6
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freehand/package.nix | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/fr/freehand/package.nix

diff --git a/pkgs/by-name/fr/freehand/package.nix b/pkgs/by-name/fr/freehand/package.nix
new file mode 100644
index 000000000000..4af9d9900031
--- /dev/null
+++ b/pkgs/by-name/fr/freehand/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  versionCheckHook,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "freehand";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "FreeHand";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-n+oRhY0WNkGKYyriPGnq0i6Kh4jJxECVYbnAVgxsaRc=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    anthropic_1
+    pillow
+    prompt-toolkit
+    rich
+  ];
+
+  optional-dependencies = with python3Packages; {
+    vertex = [ google-auth ] ++ google-auth.optional-dependencies.requests;
+  };
+
+  meta = {
+    description = "Agent harness that leaves the decisions to the model";
+    mainProgram = "freehand";
+    homepage = "https://microsoft.github.io/FreeHand/";
+    changelog = "https://github.com/microsoft/FreeHand/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ EpicEric ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
