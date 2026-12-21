From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tasmota-decode-config: init at 16.1.0
Date: Mon, 21 Dec 2026 21:09:42 +0000
Message-ID: <605715.patch.63884d821573@nixpkgs.nixlore.dev>
In-Reply-To: <605715@nixpkgs.nixlore.dev>
References: <605715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605715/commits/63884d8215738176a294bcbb8835b77f491d7d35
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ta/tasmota-decode-config/package.nix      | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ta/tasmota-decode-config/package.nix

diff --git a/pkgs/by-name/ta/tasmota-decode-config/package.nix b/pkgs/by-name/ta/tasmota-decode-config/package.nix
new file mode 100644
index 000000000000..0f2c9a46f447
--- /dev/null
+++ b/pkgs/by-name/ta/tasmota-decode-config/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "tasmota-decode-config";
+  version = "16.1.0";
+
+  src = fetchFromGitHub {
+    owner = "tasmota";
+    repo = "decode-config";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PYt58ZS5lNwB8SE6RtxVxpK8HUP1dpGczM3TwL8e0dI=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    configargparse
+    paho-mqtt
+    requests
+  ];
+
+  pyproject = true;
+
+  postInstall = ''
+    mv $out/bin/{decode-config.py,tasmota-decode-config}
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Backup/restore and decode configuration tool for Tasmota";
+    changelog = "https://github.com/tasmota/decode-config/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/tasmota/decode-config";
+    license = lib.licenses.lgpl3;
+    mainProgram = "tasmota-decode-config";
+    maintainers = with lib.maintainers; [ diogotcorreia ];
+    platforms = lib.platforms.linux;
+  };
+})
