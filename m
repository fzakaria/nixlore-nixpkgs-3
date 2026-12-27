From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] python3Packages.cloudflare: substituteInPlace -> pythonRelaxBuildSystem for hatchling
Date: Sun, 27 Dec 2026 00:29:31 +0000
Message-ID: <607828.patch.d8beb3cada14@nixpkgs.nixlore.dev>
In-Reply-To: <607828@nixpkgs.nixlore.dev>
References: <607828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607828/commits/d8beb3cada14dd0eb51c47ed4d92c71b7662b8bf
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cloudflare/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cloudflare/default.nix b/pkgs/development/python-modules/cloudflare/default.nix
index 44f179eeb3ff..f8794e36a24e 100644
--- a/pkgs/development/python-modules/cloudflare/default.nix
+++ b/pkgs/development/python-modules/cloudflare/default.nix
@@ -22,10 +22,7 @@ buildPythonPackage rec {
     hash = "sha256-ZyrXSKSY47LcZKo6jDcMhYs7RMkTuZSRW8g9sPBJa7M=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'hatchling==1.26.3' 'hatchling>=1.26.3'
-  '';
+  pythonRelaxBuildSystem = [ "hatchling" ];
 
   build-system = [
     hatchling
