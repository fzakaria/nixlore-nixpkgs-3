From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] python3Packages.langsmith: substituteInPlace -> pythonRelaxBuildSystem for hatchling
Date: Sun, 27 Dec 2026 00:29:35 +0000
Message-ID: <607828.patch.673f510e422f@nixpkgs.nixlore.dev>
In-Reply-To: <607828@nixpkgs.nixlore.dev>
References: <607828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607828/commits/673f510e422f23a0cf2a4e2de12caf3bfbb958d1
X-GitHub-Login: bengsparks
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
 
