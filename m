From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/36] python3Packages.pyvicare: unpin deprecated
Date: Mon, 28 Dec 2026 20:14:52 +0000
Message-ID: <608646.patch.cba2eaa6e3f2@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/cba2eaa6e3f21c32976593a3a3bde2254b863e9d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201452.jMZkfpv-R3mjZniwjPAE9BMWHeqjMh1SV6jPjX2y7zQ@z>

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
