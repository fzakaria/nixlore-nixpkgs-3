From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] python3Packages.submitit: substituteInPlace -> pythonRelaxBuildSystem for flit_core
Date: Mon, 28 Dec 2026 03:20:31 +0000
Message-ID: <608326.patch.3fd6d6be91b8@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/3fd6d6be91b8821b2f248c2fa4e23f99a809024d
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228032031._8vYrfl9Gxid3Zhjg_38JZE6JbTQQNmxyla2BY38jzI@z>

---
 pkgs/development/python-modules/submitit/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/submitit/default.nix b/pkgs/development/python-modules/submitit/default.nix
index da406bac42c5..e70bf4c93e91 100644
--- a/pkgs/development/python-modules/submitit/default.nix
+++ b/pkgs/development/python-modules/submitit/default.nix
@@ -28,10 +28,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-Q/2mC7viLYl8fx7dtQueZqT191EbERZPfN0WkTS/U1w=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'flit_core >=3.2,<4' flit_core
-  '';
+  pythonRelaxBuildSystem = [ "flit_core" ];
 
   build-system = [ flit-core ];
 
