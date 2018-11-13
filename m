From: "Ben Sima" <ben@bsima.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] pythonPackages.pgpy: Change 'buildInputs' to 'propogatedBuildInputs'
Date: Tue, 13 Nov 2018 21:44:50 +0000
Message-ID: <50328.patch.7b513a4e48df@nixpkgs.nixlore.dev>
In-Reply-To: <50328@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328/commits/7b513a4e48df22df38e42ff1cfad0ea304f94b7b
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pgpy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pgpy/default.nix b/pkgs/development/python-modules/pgpy/default.nix
index 1e0015308f32..66b9cc2a4922 100644
--- a/pkgs/development/python-modules/pgpy/default.nix
+++ b/pkgs/development/python-modules/pgpy/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     sha256 = "04412dddd6882ac0c5d5daf4326c28d481421851a68e25e7ac8e06cc9dc2b902";
   };
 
-  buildInputs = [ cryptography pyasn1 six singledispatch ];
+  propogatedBuildInputs = [ cryptography pyasn1 six singledispatch ];
 
   meta = with lib; {
     homepage = https://github.com/SecurityInnovation/PGPy;
