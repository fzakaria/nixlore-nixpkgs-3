From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] jiratui: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:33:33 +0000
Message-ID: <607736.patch.630ad56aced4@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/630ad56aced4698acb8b5799dcf0adffbdfad086
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jiratui/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ji/jiratui/package.nix b/pkgs/by-name/ji/jiratui/package.nix
index f2efa8437fe4..baaa7f23ae7a 100644
--- a/pkgs/by-name/ji/jiratui/package.nix
+++ b/pkgs/by-name/ji/jiratui/package.nix
@@ -18,10 +18,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-NVgvCgcEfxS1kQug2dTvkpOdZFxITBKnE9v6Ga6q3s0=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.12.5,<0.13.0" "uv_build>=0.12.5"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = with python3Packages; [
     uv-build
