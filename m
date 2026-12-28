From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/73] python3Packages.pyvicare: unpin deprecated
Date: Mon, 28 Dec 2026 20:14:51 +0000
Message-ID: <608646.patch.90d388c1ae79@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/90d388c1ae79a6ca7523861474366727d6548e5d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvicare/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pyvicare/default.nix b/pkgs/development/python-modules/pyvicare/default.nix
index c30e9bbca4a5..b2af07a2c243 100644
--- a/pkgs/development/python-modules/pyvicare/default.nix
+++ b/pkgs/development/python-modules/pyvicare/default.nix
@@ -27,6 +27,10 @@ buildPythonPackage (finalAttrs: {
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
+  pythonRelaxDeps = [
+    "deprecated"
+  ];
+
   dependencies = [
     authlib
     deprecated
