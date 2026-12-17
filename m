From: "RakTikoo" <rakshittikoo17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] blockrandom: init at 0.1.0
Date: Thu, 17 Dec 2026 21:27:57 +0000
Message-ID: <603939.patch.65b6e74b6fd3@nixpkgs.nixlore.dev>
In-Reply-To: <603939@nixpkgs.nixlore.dev>
References: <603939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603939/commits/65b6e74b6fd3b57fb8fb1978df9d18814aa85a7c
X-GitHub-Login: RakTikoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Muse (Muse Wonder)
---
 pkgs/by-name/bl/blockrandom/package.nix | 37 +++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/bl/blockrandom/package.nix

diff --git a/pkgs/by-name/bl/blockrandom/package.nix b/pkgs/by-name/bl/blockrandom/package.nix
new file mode 100644
index 000000000000..6cf6b3ac6786
--- /dev/null
+++ b/pkgs/by-name/bl/blockrandom/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "blockrandom";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-9L+9P7OhcYRXWRecn474lx/axJxGV52dAn6OFTLUHVI=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  pythonImportsCheck = [ "blockrandom" ];
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/blockrandom --help > /dev/null
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Seeded permuted-block randomization lists for small clinical trials, with a sealed list and an audit log";
+    homepage = "https://github.com/RakTikoo/blockrandom";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ RakTikoo ];
+  };
+})
