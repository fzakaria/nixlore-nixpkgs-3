From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pybugz: fix build
Date: Sat, 26 Dec 2026 20:18:11 +0000
Message-ID: <607752.patch.149fbc81ac95@nixpkgs.nixlore.dev>
In-Reply-To: <607752@nixpkgs.nixlore.dev>
References: <607752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607752/commits/149fbc81ac959c06f4c8d8257bec2ada4ee656be
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pybugz/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/py/pybugz/package.nix b/pkgs/by-name/py/pybugz/package.nix
index 898c088df653..fa4ad8f7bfda 100644
--- a/pkgs/by-name/py/pybugz/package.nix
+++ b/pkgs/by-name/py/pybugz/package.nix
@@ -18,6 +18,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   build-system = [ python3Packages.flit-core ];
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   pythonImportsCheck = [ "bugz" ];
 
   # no tests
