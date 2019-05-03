From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.routes: add nose to checkInputs
Date: Fri, 03 May 2019 19:10:24 +0000
Message-ID: <60888.patch.c9a1bff2f44c@nixpkgs.nixlore.dev>
In-Reply-To: <60888@nixpkgs.nixlore.dev>
References: <60888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60888/commits/c9a1bff2f44c3c9bbf6a6836a2836a5da6a0ea25
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/routes/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/routes/default.nix b/pkgs/development/python-modules/routes/default.nix
index 1e2e67c6206d..f5d40c48d32c 100644
--- a/pkgs/development/python-modules/routes/default.nix
+++ b/pkgs/development/python-modules/routes/default.nix
@@ -6,6 +6,7 @@
 , webob
 , coverage
 , webtest
+, nose
 }:
 
 buildPythonPackage rec {
@@ -18,7 +19,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [ repoze_lru six webob ];
-  checkInputs = [ coverage webtest ];
+  checkInputs = [ nose coverage webtest ];
 
   meta = with stdenv.lib; {
     description = "A Python re-implementation of the Rails routes system for mapping URLs to application actions";
