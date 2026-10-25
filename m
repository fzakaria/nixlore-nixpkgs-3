From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python3Packages.protobuf-py: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sun, 25 Oct 2026 06:39:10 +0000
Message-ID: <578642.patch.d9abe2b9c76f@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/d9abe2b9c76f671f6f83f002422b3b0f96a68521
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/protobuf-py/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/protobuf-py/default.nix b/pkgs/development/python-modules/protobuf-py/default.nix
index b93cbc67039b..1dbf30bf49aa 100644
--- a/pkgs/development/python-modules/protobuf-py/default.nix
+++ b/pkgs/development/python-modules/protobuf-py/default.nix
@@ -26,10 +26,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-LOxHwEYvjQv8Ghy76c92bsZcqVEwcA8K/rli6dfTRU8=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.13,<0.14" "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ uv-build ];
 
