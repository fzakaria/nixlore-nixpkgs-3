From: "Nick Sweeting" <git@sweeting.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] sharepoint-to-text: init at 3.0.0
Date: Thu, 17 Dec 2026 11:13:24 +0000
Message-ID: <603641.patch.5bde99097341@nixpkgs.nixlore.dev>
In-Reply-To: <603641@nixpkgs.nixlore.dev>
References: <603641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603641/commits/5bde9909734175fedbc309cd0144ce27229b5a0c
X-GitHub-Login: pirate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217111324.TQ0LiNjLzoFJye83nzq7Do0fxqyeYhkZlOXniWmYA_k@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 .../by-name/sh/sharepoint-to-text/package.nix | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/sh/sharepoint-to-text/package.nix

diff --git a/pkgs/by-name/sh/sharepoint-to-text/package.nix b/pkgs/by-name/sh/sharepoint-to-text/package.nix
new file mode 100644
index 000000000000..12f98fa42e9b
--- /dev/null
+++ b/pkgs/by-name/sh/sharepoint-to-text/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  python3Packages,
+  versionCheckHook,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "sharepoint-to-text";
+  version = "3.0.0";
+  pyproject = true;
+  src = python3Packages.fetchPypi {
+    pname = "sharepoint_to_text";
+    inherit (finalAttrs) version;
+    hash = "sha256-fb/odqNfIg3kOGg8osKJ2V5c8RiqMPZLNce1FQfwKDw=";
+  };
+  build-system = [ python3Packages.hatchling ];
+  dependencies = with python3Packages; [
+    charset-normalizer
+    defusedxml
+    mail-parser
+    msg-parser
+    olefile
+    openpyxl
+    pycryptodome
+    pypdf
+    pyxlsb
+    xlrd
+  ];
+  pythonImportsCheck = [ "sharepoint2text.cli" ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  meta = {
+    description = "Extract text from Office documents, email and other SharePoint files";
+    homepage = "https://github.com/Horsmann/sharepoint-to-text";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.pirate ];
+    mainProgram = "sharepoint2text";
+  };
+})
