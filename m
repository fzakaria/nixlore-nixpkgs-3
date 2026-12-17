From: "RakTikoo" <rakshittikoo17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] expiry-radar: init at 0.3.1
Date: Thu, 17 Dec 2026 21:28:08 +0000
Message-ID: <603941.patch.85f8f34a3c2f@nixpkgs.nixlore.dev>
In-Reply-To: <603941@nixpkgs.nixlore.dev>
References: <603941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603941/commits/85f8f34a3c2f484fa45bd925805c9720e294d2fe
X-GitHub-Login: RakTikoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Muse (Muse Wonder)
---
 pkgs/by-name/ex/expiry-radar/package.nix | 38 ++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ex/expiry-radar/package.nix

diff --git a/pkgs/by-name/ex/expiry-radar/package.nix b/pkgs/by-name/ex/expiry-radar/package.nix
new file mode 100644
index 000000000000..73b5307cd4d2
--- /dev/null
+++ b/pkgs/by-name/ex/expiry-radar/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "expiry-radar";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "expiry_radar";
+    inherit (finalAttrs) version;
+    hash = "sha256-0SWNvVg/74+SDO8g2ux71aQYKuD7Ewrh2CfC2tgFWPY=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  pythonImportsCheck = [ "expiry_radar" ];
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/expiry-radar --help > /dev/null
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Find expiring certificates, JWTs and hardcoded valid-until dates in a repo before they break it";
+    homepage = "https://github.com/RakTikoo/expiry-radar";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ RakTikoo ];
+  };
+})
