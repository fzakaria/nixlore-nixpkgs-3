From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python3Packages.postgrest: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sun, 25 Oct 2026 06:39:07 +0000
Message-ID: <578642.patch.2c92fa7303fa@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/2c92fa7303fabffcd49b1f248bf36c8710381b13
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/postgrest/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/postgrest/default.nix b/pkgs/development/python-modules/postgrest/default.nix
index 94a735648f14..e78715c2d72c 100644
--- a/pkgs/development/python-modules/postgrest/default.nix
+++ b/pkgs/development/python-modules/postgrest/default.nix
@@ -39,10 +39,7 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ httpx.optional-dependencies.http2;
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'uv_build>=0.8.3,<0.9.0' 'uv_build>=0.8.3'
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   nativeCheckInputs = [
     pytestCheckHook
