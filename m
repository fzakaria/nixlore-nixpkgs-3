From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python3Packages.llama-cloud: substituteInPlace -> pythonRelaxBuildSystem for hatchling
Date: Fri, 18 Dec 2026 23:03:51 +0000
Message-ID: <604439.patch.30d85c643511@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/30d85c643511b4d32bfc2bc0296c50831e9f7054
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llama-cloud/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/llama-cloud/default.nix b/pkgs/development/python-modules/llama-cloud/default.nix
index 4dd3109ffb39..76ecebfa8321 100644
--- a/pkgs/development/python-modules/llama-cloud/default.nix
+++ b/pkgs/development/python-modules/llama-cloud/default.nix
@@ -34,10 +34,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-injbKXZKUMDvcph5YIBlSd8waJKhm7T2681cBI8iwYY=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "hatchling==1.26.3" "hatchling>=1.26.3"
-  '';
+  pythonRelaxBuildSystem = [ "hatchling" ];
 
   build-system = [
     hatchling
