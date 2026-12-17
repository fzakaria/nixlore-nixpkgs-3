From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcm2bids: init at 3.3.1
Date: Thu, 17 Dec 2026 19:53:57 +0000
Message-ID: <603903.patch.e4edf9e43a6d@nixpkgs.nixlore.dev>
In-Reply-To: <603903@nixpkgs.nixlore.dev>
References: <603903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603903/commits/e4edf9e43a6daddf377717a02eee2dc45641ec2c
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dcm2bids/package.nix | 38 ++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/dc/dcm2bids/package.nix

diff --git a/pkgs/by-name/dc/dcm2bids/package.nix b/pkgs/by-name/dc/dcm2bids/package.nix
new file mode 100644
index 000000000000..b7f8a1503181
--- /dev/null
+++ b/pkgs/by-name/dc/dcm2bids/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  dcm2niix,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "dcm2-bids";
+  version = "3.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "UNFmontreal";
+    repo = "Dcm2Bids";
+    tag = finalAttrs.version;
+    hash = "sha256-IPXevRDE3xHJVpqBt+BqOxte3mnbc2uJI0JXTf5YvBI=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  propagatedBuildInputs = [ dcm2niix ];
+
+  pythonImportsCheck = [
+    "dcm2bids"
+  ];
+
+  meta = {
+    description = "Reorganise NIfTI files from dcm2niix into the Brain Imaging Data Structure";
+    homepage = "https://unfmontreal.github.io/Dcm2Bids";
+    changelog = "https://github.com/UNFmontreal/Dcm2Bids/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+    mainProgram = "dcm2bids";
+  };
+})
