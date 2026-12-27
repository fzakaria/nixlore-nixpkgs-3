From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] openhack: substituteInPlace -> pythonRelaxBuildSystem for hatchling
Date: Sun, 27 Dec 2026 00:29:28 +0000
Message-ID: <607828.patch.3d3e27d83ce7@nixpkgs.nixlore.dev>
In-Reply-To: <607828@nixpkgs.nixlore.dev>
References: <607828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607828/commits/3d3e27d83ce76a84551e357744d4189befa7a30f
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openhack/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openhack/package.nix b/pkgs/by-name/op/openhack/package.nix
index 5dfd23855f57..0890994a0e16 100644
--- a/pkgs/by-name/op/openhack/package.nix
+++ b/pkgs/by-name/op/openhack/package.nix
@@ -18,10 +18,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-vdjOjCeYXlwia1NBKkD94fPHjb4Ho/69NrCOLoz51No=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "hatchling>=1.31,<1.32" "hatchling"
-  '';
+  pythonRelaxBuildSystem = [ "hatchling" ];
 
   build-system = with python3Packages; [ hatchling ];
 
