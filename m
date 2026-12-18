From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] ggshield: substituteInPlace -> pythonRelaxBuildSystem for hatchling
Date: Fri, 18 Dec 2026 23:03:41 +0000
Message-ID: <604439.patch.878af3142469@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/878af3142469ca6d2b2135aeabd9e04241995b95
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gg/ggshield/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/gg/ggshield/package.nix b/pkgs/by-name/gg/ggshield/package.nix
index 2225536fa789..fc4757a82eec 100644
--- a/pkgs/by-name/gg/ggshield/package.nix
+++ b/pkgs/by-name/gg/ggshield/package.nix
@@ -18,10 +18,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-5fLgn2XnvwIlKskI0w/5yFWTDrE7cPwXBDxXjqrCY1I=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "hatchling==1.33.0" "hatchling"
-  '';
+  pythonRelaxBuildSystem = [ "hatchling" ];
 
   pythonRelaxDeps = true;
 
