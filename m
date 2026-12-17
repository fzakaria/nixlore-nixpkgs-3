From: "RakTikoo" <rakshittikoo17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kicad-preflight: init at 0.7.1
Date: Thu, 17 Dec 2026 21:28:04 +0000
Message-ID: <603940.patch.dd1c61bafc9f@nixpkgs.nixlore.dev>
In-Reply-To: <603940@nixpkgs.nixlore.dev>
References: <603940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603940/commits/dd1c61bafc9fbf97693a6cd4040cd0c2eb77e83f
X-GitHub-Login: RakTikoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Muse (Muse Wonder)
---
 pkgs/by-name/ki/kicad-preflight/package.nix | 38 +++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ki/kicad-preflight/package.nix

diff --git a/pkgs/by-name/ki/kicad-preflight/package.nix b/pkgs/by-name/ki/kicad-preflight/package.nix
new file mode 100644
index 000000000000..21b80d4a355e
--- /dev/null
+++ b/pkgs/by-name/ki/kicad-preflight/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "kicad-preflight";
+  version = "0.7.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "kicad_preflight";
+    inherit (finalAttrs) version;
+    hash = "sha256-f2X1gqIJFMRpBtrsyCzuqaku+b0JHhAbi4Rw3BCNui8=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  pythonImportsCheck = [ "preflight" ];
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/kicad-preflight --help > /dev/null
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Pre-order checks for KiCad PCB projects: BOM, Gerber, netlist/ERC-lite and schematic-PCB parity checks";
+    homepage = "https://github.com/RakTikoo/kicad-preflight";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ RakTikoo ];
+  };
+})
