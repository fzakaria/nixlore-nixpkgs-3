From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exegol4: fix invalid gitpython version
Date: Mon, 14 Dec 2026 21:48:16 +0000
Message-ID: <602507.patch.31d3d967f63a@nixpkgs.nixlore.dev>
In-Reply-To: <602507@nixpkgs.nixlore.dev>
References: <602507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602507/commits/31d3d967f63a08363907533876c97ec5ea91a9af
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gitpython, at the time of writing this commit is at `3.2.1`,
we don't want to keep updating this each update as long as it works
---
 pkgs/by-name/ex/exegol4/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ex/exegol4/package.nix b/pkgs/by-name/ex/exegol4/package.nix
index 8419c0bb48cf..6565cda6d189 100644
--- a/pkgs/by-name/ex/exegol4/package.nix
+++ b/pkgs/by-name/ex/exegol4/package.nix
@@ -14,6 +14,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-+LnZSFRW7EvG+cPwMStgO6qD4AjOGkLzCarXBrW3Aak=";
   };
 
+  postPatch = ''
+    sed -i 's/GitPython~=3.1.43/GitPython>=3.1.43/' pyproject.toml
+  '';
+
   build-system = with python3Packages; [ pdm-backend ];
 
   pythonRelaxDeps = [
