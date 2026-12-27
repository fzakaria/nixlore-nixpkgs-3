From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] python3Packages.willow: substituteInPlace -> pythonRelaxBuildSystem for flit_core
Date: Sun, 27 Dec 2026 00:44:57 +0000
Message-ID: <607833.patch.d28ec6ff7b1a@nixpkgs.nixlore.dev>
In-Reply-To: <607833@nixpkgs.nixlore.dev>
References: <607833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607833/commits/d28ec6ff7b1a5bd92dcdad5862d20cb1a25d45b4
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/willow/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/willow/default.nix b/pkgs/development/python-modules/willow/default.nix
index 80781e412ed7..e5bd4fb886a7 100644
--- a/pkgs/development/python-modules/willow/default.nix
+++ b/pkgs/development/python-modules/willow/default.nix
@@ -24,10 +24,7 @@ buildPythonPackage rec {
     hash = "sha256-vboQwOEDRdbwmLT2EW1iF98ZuyzEzlrP2k2ZcvVKjFE=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'flit_core >=3.2,<4' flit_core
-  '';
+  pythonRelaxBuildSystem = [ "flit_core" ];
 
   build-system = [ flit-core ];
 
