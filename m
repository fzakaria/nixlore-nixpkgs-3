From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sslstrip: relax twisted
Date: Thu, 31 Dec 2026 01:51:38 +0000
Message-ID: <609678.patch.9e0d30dd09fb@nixpkgs.nixlore.dev>
In-Reply-To: <609678@nixpkgs.nixlore.dev>
References: <609678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609678/commits/9e0d30dd09fb525dbc06d578419a1414a93baceb
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sslstrip/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ss/sslstrip/package.nix b/pkgs/by-name/ss/sslstrip/package.nix
index 6f165fc5e11b..1e2cd2ec636e 100644
--- a/pkgs/by-name/ss/sslstrip/package.nix
+++ b/pkgs/by-name/ss/sslstrip/package.nix
@@ -16,12 +16,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-FB3xebfJS+7gS9aO0+dLHXHofKrTkeILqPIRNq/66RM=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build==0.12.5" "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
-  pythonRelaxDeps = [ "brotli" ];
+  pythonRelaxDeps = [
+    "brotli"
+    "twisted"
+  ];
 
   build-system = with python3.pkgs; [ uv-build ];
 
