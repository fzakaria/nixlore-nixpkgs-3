From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python3Packages.fireworks-ai: substituteInPlace -> pythonRelaxBuildSystem for hatchling
Date: Fri, 18 Dec 2026 23:03:47 +0000
Message-ID: <604439.patch.42ec6080120b@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/42ec6080120bccf4de079e847c6599b99b2014b7
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fireworks-ai/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/fireworks-ai/default.nix b/pkgs/development/python-modules/fireworks-ai/default.nix
index 7d82c4d241fe..d105d173ff5b 100644
--- a/pkgs/development/python-modules/fireworks-ai/default.nix
+++ b/pkgs/development/python-modules/fireworks-ai/default.nix
@@ -47,10 +47,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-4jsArtUnpzfWo9ksvOlOc6LIY+oUPvSIpshbsbTthyk=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "hatchling==1.26.3" "hatchling>=1.26.3"
-  '';
+  pythonRelaxBuildSystem = [ "hatchling" ];
 
   build-system = [
     hatchling
