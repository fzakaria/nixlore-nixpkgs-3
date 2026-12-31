From: "zrbx9803" <zrbx9803@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pywalfox-native: disable python metadata check
Date: Thu, 31 Dec 2026 04:29:05 +0000
Message-ID: <609708.patch.c9980a4726cb@nixpkgs.nixlore.dev>
In-Reply-To: <609708@nixpkgs.nixlore.dev>
References: <609708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609708/commits/c9980a4726cb8bbc1d2399a8ce743d54ebb8936f
X-GitHub-Login: zrbx9803
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pywalfox-native/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/py/pywalfox-native/package.nix b/pkgs/by-name/py/pywalfox-native/package.nix
index 134313b53dd6..8139d79fc789 100644
--- a/pkgs/by-name/py/pywalfox-native/package.nix
+++ b/pkgs/by-name/py/pywalfox-native/package.nix
@@ -8,6 +8,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   version = "2.9.0";
   pyproject = true;
 
+  # Python project is called pywalfox
+  dontCheckPythonMetadata = true;
+
   src = fetchFromGitHub {
     owner = "Frewacom";
     repo = "pywalfox-native";
