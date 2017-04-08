From: "Andrew R. M" <andrewmiller237@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hy: Fix build inputs
Date: Sat, 08 Apr 2017 16:59:14 +0000
Message-ID: <24747.patch.b82dd1ca22cb@nixpkgs.nixlore.dev>
In-Reply-To: <24747@nixpkgs.nixlore.dev>
References: <24747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24747/commits/b82dd1ca22cb24d9c6e4edf0128b551d23eddbf7
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appdirs needs to be in `propogatedBuildInputs` for hy to run
---
 pkgs/development/interpreters/hy/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/hy/default.nix b/pkgs/development/interpreters/hy/default.nix
index e1ce01b59068..29dee17896e7 100644
--- a/pkgs/development/interpreters/hy/default.nix
+++ b/pkgs/development/interpreters/hy/default.nix
@@ -9,8 +9,7 @@ pythonPackages.buildPythonApplication rec {
     sha256 = "1msqv747iz12r73mz4qvsmlwkddwjvrahlrk7ysrcz07h7dsscxs";
   };
 
-  buildInputs = [ pythonPackages.appdirs ];
-  propagatedBuildInputs = [ pythonPackages.clint pythonPackages.astor pythonPackages.rply ];
+  propagatedBuildInputs = with pythonPacckages; [ appdirs clint astor rply ];
 
   meta = {
     description = "A LISP dialect embedded in Python";
