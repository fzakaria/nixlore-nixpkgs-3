From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] python3Packages.safety-schemas: substituteInPlace -> pythonRelaxBuildSystem for hatchling
Date: Sun, 27 Dec 2026 00:29:42 +0000
Message-ID: <607828.patch.25f1038ca9c4@nixpkgs.nixlore.dev>
In-Reply-To: <607828@nixpkgs.nixlore.dev>
References: <607828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607828/commits/25f1038ca9c469da4d678f3c9783f55f89d61e0a
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/safety-schemas/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/safety-schemas/default.nix b/pkgs/development/python-modules/safety-schemas/default.nix
index 2583a4c02b8e..1733a4da75c0 100644
--- a/pkgs/development/python-modules/safety-schemas/default.nix
+++ b/pkgs/development/python-modules/safety-schemas/default.nix
@@ -21,10 +21,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-TdTAFrwOTG6z6R4LuHkEy6wC+KVKgqG+OPzOIU3S31M=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace hatchling==1.26.3 hatchling
-  '';
+  pythonRelaxBuildSystem = [ "hatchling" ];
 
   build-system = [ hatchling ];
 
