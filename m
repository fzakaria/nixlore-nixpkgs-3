From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] python3Packages.aioprocessing: relax flit-core build-system
Date: Tue, 29 Dec 2026 20:24:13 +0000
Message-ID: <609091.patch.24b1d909c0b4@nixpkgs.nixlore.dev>
In-Reply-To: <609091@nixpkgs.nixlore.dev>
References: <609091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609091/commits/24b1d909c0b465f9978701c3fa4be536fe7d6b21
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioprocessing/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aioprocessing/default.nix b/pkgs/development/python-modules/aioprocessing/default.nix
index f9ac32647e6c..98cb91b6e1ae 100644
--- a/pkgs/development/python-modules/aioprocessing/default.nix
+++ b/pkgs/development/python-modules/aioprocessing/default.nix
@@ -17,6 +17,8 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ flit-core ];
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   # Tests aren't included in pypi package
   doCheck = false;
 
