From: "Jesse Wattenbarger" <jesse.j.wattenbarger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/interpreters/hy/default.nix
Date: Tue, 07 Apr 2020 20:00:25 +0000
Message-ID: <84661.patch.027c7f0acb09@nixpkgs.nixlore.dev>
In-Reply-To: <84661@nixpkgs.nixlore.dev>
References: <84661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84661/commits/027c7f0acb09c09c04b1f583d9e1058d89e19ebe
X-GitHub-Login: jjwatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/interpreters/hy/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/hy/default.nix b/pkgs/development/interpreters/hy/default.nix
index 0a31e3b933a0..cba8bf720c53 100644
--- a/pkgs/development/interpreters/hy/default.nix
+++ b/pkgs/development/interpreters/hy/default.nix
@@ -21,13 +21,11 @@ python3Packages.buildPythonApplication rec {
     pygments
   ];
 
+  # Hy does not include tests in the source distribution from PyPI, so only test executable.
   checkPhase = ''
-    PATH=$out/bin:$PATH pytest
+    $out/bin/hy --help > /dev/null
   '';
 
-  # Hy does not include tests in the source distribution from PyPI, so skip testing.
-  doCheck = false;
-
   meta = with stdenv.lib; {
     description = "A LISP dialect embedded in Python";
     homepage = "http://hylang.org/";
