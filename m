From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] vimhjkl: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:33:46 +0000
Message-ID: <607736.patch.f037dade1a6f@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/f037dade1a6f7f6bd611e122d1e7a547157b066a
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vimhjkl/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/vi/vimhjkl/package.nix b/pkgs/by-name/vi/vimhjkl/package.nix
index 977ab33f2604..2f4d7c0d8971 100644
--- a/pkgs/by-name/vi/vimhjkl/package.nix
+++ b/pkgs/by-name/vi/vimhjkl/package.nix
@@ -26,10 +26,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "vimhjkl"
   ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.11,<0.12" "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   passthru = {
     updateScript = nix-update-script { };
