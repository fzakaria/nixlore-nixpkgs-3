From: "RakTikoo" <rakshittikoo17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci-command-truth: init at 0.4.1
Date: Thu, 17 Dec 2026 21:28:12 +0000
Message-ID: <603942.patch.e9fba74ed736@nixpkgs.nixlore.dev>
In-Reply-To: <603942@nixpkgs.nixlore.dev>
References: <603942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603942/commits/e9fba74ed736d51b94aef1b496246532e9df3114
X-GitHub-Login: RakTikoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Muse (Muse Wonder)
---
 pkgs/by-name/ci/ci-command-truth/package.nix | 38 ++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ci/ci-command-truth/package.nix

diff --git a/pkgs/by-name/ci/ci-command-truth/package.nix b/pkgs/by-name/ci/ci-command-truth/package.nix
new file mode 100644
index 000000000000..7c954a6656b8
--- /dev/null
+++ b/pkgs/by-name/ci/ci-command-truth/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "ci-command-truth";
+  version = "0.4.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "ci_command_truth";
+    inherit (finalAttrs) version;
+    hash = "sha256-RDgbs2NAbwCXZhc+4iltnmjcvVabKAqPxzfy4baxTwU=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  pythonImportsCheck = [ "ci_command_truth" ];
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/ci-command-truth --help > /dev/null
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Verify that every run: command in GitHub workflows actually exists: npm/make/just/task targets, script files and python -m modules";
+    homepage = "https://github.com/RakTikoo/ci-command-truth";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ RakTikoo ];
+  };
+})
