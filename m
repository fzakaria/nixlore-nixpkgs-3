From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python3Packages.langsmith: substituteInPlace -> pythonRelaxBuildSystem for hatchling
Date: Fri, 18 Dec 2026 23:03:50 +0000
Message-ID: <604439.patch.7002ae371995@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/7002ae371995633ff3769f940761a9207e40c534
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langsmith/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/langsmith/default.nix b/pkgs/development/python-modules/langsmith/default.nix
index 29ddb94d86fd..fb01ab8b6772 100644
--- a/pkgs/development/python-modules/langsmith/default.nix
+++ b/pkgs/development/python-modules/langsmith/default.nix
@@ -51,9 +51,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-ta7AE9R4owTIHjmDhFx0iGdx+0pPuFUCMFCEwvXvnh0=";
   };
 
-  postPatch = ''
-    sed -i -E 's/"hatchling==[^"]+"/"hatchling"/' pyproject.toml
-  '';
+  pythonRelaxBuildSystem = [ "hatchling" ];
 
   pythonRelaxDeps = [ "orjson" ];
 
