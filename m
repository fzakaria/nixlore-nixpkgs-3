From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] python3Packages.protobuf-py-pure: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sun, 25 Oct 2026 06:39:09 +0000
Message-ID: <578642.patch.23869c00a9a2@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/23869c00a9a21352f0a4ec8c0cc2cc97a884ab9a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/protobuf-py-pure/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/protobuf-py-pure/default.nix b/pkgs/development/python-modules/protobuf-py-pure/default.nix
index 396c071daa47..2eb32a1f12b5 100644
--- a/pkgs/development/python-modules/protobuf-py-pure/default.nix
+++ b/pkgs/development/python-modules/protobuf-py-pure/default.nix
@@ -18,10 +18,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-RyujC08dipXIK4jcKquklk3j4YP9dZM0OEXkSpL3jt4=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.13,<0.14" "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ uv-build ];
 
