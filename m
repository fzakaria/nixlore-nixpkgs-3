From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mir-qualia: fix and enable tests
Date: Fri, 01 Jan 2027 23:20:40 +0000
Message-ID: <610351.patch.1964252e96de@nixpkgs.nixlore.dev>
In-Reply-To: <610351@nixpkgs.nixlore.dev>
References: <610351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610351/commits/1964252e96de2d27b0aea4c4b713264d70e6a308
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mir-qualia/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mir-qualia/package.nix b/pkgs/by-name/mi/mir-qualia/package.nix
index d7aba519c73f..16ce1d407ef8 100644
--- a/pkgs/by-name/mi/mir-qualia/package.nix
+++ b/pkgs/by-name/mi/mir-qualia/package.nix
@@ -16,7 +16,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   build-system = with python3Packages; [ setuptools ];
 
-  buildInputs = with python3Packages; [ pytest ];
+  pythonImportsCheck = [ "mir" ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
 
   meta = {
     description = "Dynamically enable sections of config files";
