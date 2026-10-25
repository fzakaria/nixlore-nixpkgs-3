From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python3Packages.potentials: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sun, 25 Oct 2026 06:39:08 +0000
Message-ID: <578642.patch.28befb8bc632@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/28befb8bc632b8b77fa01a9645a3d01198e4b37c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/potentials/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/potentials/default.nix b/pkgs/development/python-modules/potentials/default.nix
index 8939b8e4063a..d7ebb26b1724 100644
--- a/pkgs/development/python-modules/potentials/default.nix
+++ b/pkgs/development/python-modules/potentials/default.nix
@@ -32,10 +32,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-GGEpxp0ww8Ridiol5xqAYA6zXUFnOGiMvka49nlJHEU=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.11.26,<0.12" "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ uv-build ];
 
