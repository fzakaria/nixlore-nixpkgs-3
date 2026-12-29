From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.control: fix build on darwin
Date: Tue, 29 Dec 2026 23:12:26 +0000
Message-ID: <609197.patch.05719d4a5cbd@nixpkgs.nixlore.dev>
In-Reply-To: <609197@nixpkgs.nixlore.dev>
References: <609197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609197/commits/05719d4a5cbdf6ab3efc9ee3bf19b3879d85ec6b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/control/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/control/default.nix b/pkgs/development/python-modules/control/default.nix
index 599d6f68c0ce..dfbd5152580b 100644
--- a/pkgs/development/python-modules/control/default.nix
+++ b/pkgs/development/python-modules/control/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   cvxopt,
   fetchFromGitHub,
@@ -63,6 +64,11 @@ buildPythonPackage rec {
   ]
   ++ lib.concatAttrValues optional-dependencies;
 
+  # Use a headless matplotlib backend on Darwin
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export MPLBACKEND=agg
+  '';
+
   pythonImportsCheck = [ "control" ];
 
   disabledTestPaths = [
