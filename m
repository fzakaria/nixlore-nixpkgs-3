From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python3Packages.filelock: fix riscv64-linux build
Date: Mon, 28 Dec 2026 00:55:28 +0000
Message-ID: <608285.patch.521559078fbb@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/521559078fbbda68cff381127aab4a96f2540a40
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/filelock/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/filelock/default.nix b/pkgs/development/python-modules/filelock/default.nix
index 0c7e64cfc903..ddad8708a813 100644
--- a/pkgs/development/python-modules/filelock/default.nix
+++ b/pkgs/development/python-modules/filelock/default.nix
@@ -29,6 +29,13 @@ buildPythonPackage (finalAttrs: {
     substituteInPlace pyproject.toml \
       --replace-fail '"python-sbom[hatch]>=0.1.2",' "" \
       --replace-fail 'build.hooks.python-sbom = {}' ""
+  ''
+  # 100-thread contention tests exceed their hard-coded 60 s timeout
+  + lib.optionalString stdenv.hostPlatform.isRiscV64 ''
+    substituteInPlace tests/core/test_threading.py \
+      --replace-fail \
+        "@pytest.mark.timeout(60)" \
+        "@pytest.mark.timeout(600)"
   '';
 
   build-system = [
