From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] python3Packages.fenics-basix: run tests from ../test (#1)
Date: Tue, 22 Dec 2026 14:24:30 +0000
Message-ID: <605994.patch.27a24c8107ca@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/27a24c8107ca02ab1c655738195c082c9faf9acc
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Python build changes into python/, so the check phase starts there.
Return to the repository test directory with a relative path.

Co-authored-by: Cursor Agent <cursoragent@cursor.com>
---
 pkgs/development/python-modules/fenics-basix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fenics-basix/default.nix b/pkgs/development/python-modules/fenics-basix/default.nix
index d07fe3215af3..a17f60e99491 100644
--- a/pkgs/development/python-modules/fenics-basix/default.nix
+++ b/pkgs/development/python-modules/fenics-basix/default.nix
@@ -65,7 +65,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   preCheck = ''
-    cd "$NIX_BUILD_TOP/$sourceRoot/test"
+    cd ../test
   '';
 
   meta = {
