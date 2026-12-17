From: "RakTikoo" <rakshittikoo17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] phantomdep-pr-gate: init at 0.3.1
Date: Thu, 17 Dec 2026 21:28:16 +0000
Message-ID: <603943.patch.742803f7dde2@nixpkgs.nixlore.dev>
In-Reply-To: <603943@nixpkgs.nixlore.dev>
References: <603943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603943/commits/742803f7dde298a73bc467c5b2a7e855353623ae
X-GitHub-Login: RakTikoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Muse (Muse Wonder)
---
 .../by-name/ph/phantomdep-pr-gate/package.nix | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ph/phantomdep-pr-gate/package.nix

diff --git a/pkgs/by-name/ph/phantomdep-pr-gate/package.nix b/pkgs/by-name/ph/phantomdep-pr-gate/package.nix
new file mode 100644
index 000000000000..76f9213eeedb
--- /dev/null
+++ b/pkgs/by-name/ph/phantomdep-pr-gate/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "phantomdep-pr-gate";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "phantomdep_pr_gate";
+    inherit (finalAttrs) version;
+    hash = "sha256-aHRsdck5MBSyqBmVYTOQDjpgpLdU6AdHEoY1Xl2zmT8=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  pythonImportsCheck = [ "phantomdep" ];
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/phantomdep --help > /dev/null
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Audit the dependencies a pull request adds for phantom packages, typosquats and newborn names on npm and PyPI";
+    homepage = "https://github.com/RakTikoo/phantomdep-pr-gate";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ RakTikoo ];
+    mainProgram = "phantomdep";
+  };
+})
