From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.sphinx-external-toc: substituteInPlace -> pythonRelaxBuildSystem for flit_core
Date: Mon, 28 Dec 2026 03:20:26 +0000
Message-ID: <608326.patch.1c55b36e1bea@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/1c55b36e1beab09f080d6da68602812c1d34299b
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228032026.m0e0Xu-JXulvJmd14EQZqq2SMLl-miwctm4sSdaoNj0@z>

---
 .../python-modules/sphinx-external-toc/default.nix           | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-external-toc/default.nix b/pkgs/development/python-modules/sphinx-external-toc/default.nix
index 1e40292be105..52db1a324d30 100644
--- a/pkgs/development/python-modules/sphinx-external-toc/default.nix
+++ b/pkgs/development/python-modules/sphinx-external-toc/default.nix
@@ -21,10 +21,7 @@ buildPythonPackage rec {
     hash = "sha256-+BgzhlAG9rSpslUKJHSm49fn8ssjuiMwkmBXfqZVUvY=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'flit_core >=3.4,<4' flit_core
-  '';
+  pythonRelaxBuildSystem = [ "flit_core" ];
 
   build-system = [ flit-core ];
 
