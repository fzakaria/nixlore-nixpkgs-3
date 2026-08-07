From: "Yordi de Kleijn" <yordi@orv.ae>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hbkit: init at 0.5.4
Date: Fri, 07 Aug 2026 16:03:05 +0000
Message-ID: <550225.patch.c951484e902b@nixpkgs.nixlore.dev>
In-Reply-To: <550225@nixpkgs.nixlore.dev>
References: <550225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550225/commits/c951484e902bd1982fc6fb59b692bf471169d951
X-GitHub-Login: YordiLorenzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recovers files from Synology Hyper Backup (.hbk) archives without a NAS or any
Synology software.

hbkit dlopen()s liblz4 rather than linking it, so makeWrapperArgs pins HBK_LZ4 to
the store path. Without it the package builds and imports cleanly, then fails the
first time someone extracts a file. preCheck sets the same path, so the tests
that extract from synthetic archives run instead of skipping.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/hb/hbkit/package.nix | 70 +++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/hb/hbkit/package.nix

diff --git a/pkgs/by-name/hb/hbkit/package.nix b/pkgs/by-name/hb/hbkit/package.nix
new file mode 100644
index 000000000000..8ad5ff119ec4
--- /dev/null
+++ b/pkgs/by-name/hb/hbkit/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  python3Packages,
+  fetchFromGitHub,
+  lz4,
+  versionCheckHook,
+}:
+
+let
+  # hbkit dlopen()s liblz4 by name instead of linking it, and nothing is on a default
+  # library search path here, so point it straight at the store path.
+  liblz4 = "${lz4.lib}/lib/liblz4${stdenv.hostPlatform.extensions.sharedLibrary}";
+in
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "hbkit";
+  version = "0.5.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "YordiLorenzo";
+    repo = "hbkit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Rzf7hDEDe39ZMaLj5YWzWmLYmdNppC27orerfZjWSok=";
+  };
+
+  build-system = [ python3Packages.hatchling ];
+
+  dependencies = with python3Packages; [
+    textual
+    pynacl
+    cryptography
+  ];
+
+  makeWrapperArgs = [
+    "--set"
+    "HBK_LZ4"
+    liblz4
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+
+  # without it the tests that extract from synthetic archives skip themselves
+  preCheck = ''
+    export HBK_LZ4="${liblz4}"
+  '';
+
+  pythonImportsCheck = [ "hbkit" ];
+
+  meta = {
+    description = "Recover files from Synology Hyper Backup (.hbk) archives";
+    longDescription = ''
+      hbkit reads Synology Hyper Backup archives directly, without a NAS or any
+      Synology software. It restores the original directory tree and mtimes,
+      verifies every chunk against the checksums stored in the archive, and can
+      read client-side encrypted archives given the password. Includes a
+      full-screen browser (hbk-tui) and can work against an archive kept in S3 or
+      R2 over an rclone mount.
+    '';
+    homepage = "https://github.com/YordiLorenzo/hbkit";
+    changelog = "https://github.com/YordiLorenzo/hbkit/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "hbk";
+    maintainers = with lib.maintainers; [ yordilorenzo ];
+  };
+})
