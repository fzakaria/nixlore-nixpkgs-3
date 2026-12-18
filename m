From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python3Packages.mail-parser: substituteInPlace -> pythonRelaxBuildSystem for hatchling
Date: Fri, 18 Dec 2026 23:03:53 +0000
Message-ID: <604439.patch.b0ac1cdf612a@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/b0ac1cdf612ac1b9723d41155d62e7a7c4be6a9e
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mail-parser/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mail-parser/default.nix b/pkgs/development/python-modules/mail-parser/default.nix
index afeae7cecf45..fac676e44568 100644
--- a/pkgs/development/python-modules/mail-parser/default.nix
+++ b/pkgs/development/python-modules/mail-parser/default.nix
@@ -23,10 +23,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-eiLnNTkBanoJkBthOLsblL0VEWNUKtGV1c2obMuUXJA=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "hatchling>=1.27,<1.32" "hatchling"
-  '';
+  pythonRelaxBuildSystem = [ "hatchling" ];
 
   build-system = [ hatchling ];
 
