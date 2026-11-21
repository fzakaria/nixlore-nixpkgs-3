From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] pybugz: fix build
Date: Sat, 21 Nov 2026 12:32:47 +0000
Message-ID: <591265.patch.3f37dad11f2e@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/3f37dad11f2e1e078b59a637308d98e54af72b4d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/by-name/py/pybugz/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/py/pybugz/package.nix b/pkgs/by-name/py/pybugz/package.nix
index 898c088df653..c6f8f1b8d6ca 100644
--- a/pkgs/by-name/py/pybugz/package.nix
+++ b/pkgs/by-name/py/pybugz/package.nix
@@ -16,8 +16,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-NwIZYcm+9+wsToIHf1bHotZm5lA0y2OeTGSmREzj17s=";
   };
 
+  nativeBuildInputs = [ python3Packages.pyprojectVersionPatchHook ];
+
   build-system = [ python3Packages.flit-core ];
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   pythonImportsCheck = [ "bugz" ];
 
   # no tests
