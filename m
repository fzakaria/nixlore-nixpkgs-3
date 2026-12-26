From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xclim: fix build
Date: Sat, 26 Dec 2026 03:07:08 +0000
Message-ID: <607482.patch.6638db13de76@nixpkgs.nixlore.dev>
In-Reply-To: <607482@nixpkgs.nixlore.dev>
References: <607482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607482/commits/6638db13de76885b46a37a8aa1b3f3921740e744
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/xclim/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/xclim/default.nix b/pkgs/development/python-modules/xclim/default.nix
index 3dcba6ddd96a..6fde47920e23 100644
--- a/pkgs/development/python-modules/xclim/default.nix
+++ b/pkgs/development/python-modules/xclim/default.nix
@@ -45,6 +45,8 @@ buildPythonPackage rec {
     hash = "sha256-1XuviMw8roOmrzRJZOX9x7Xf7HjElmbE1GC50RKg9XY=";
   };
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   build-system = [
     flit
     setuptools
