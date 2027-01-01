From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.rdflib: reduce test dependencies
Date: Fri, 01 Jan 2027 23:55:29 +0000
Message-ID: <610364.patch.84b536a56569@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/84b536a56569c2d6cf4a669b3e51573f8b6fb7d5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101235529.Khjdib2Tn8CrYBB7VFjsOMBgXwRIJez-2_KQIzJYYUg@z>

---
 pkgs/development/python-modules/rdflib/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rdflib/default.nix b/pkgs/development/python-modules/rdflib/default.nix
index 61c14af1cf66..2fce6216b914 100644
--- a/pkgs/development/python-modules/rdflib/default.nix
+++ b/pkgs/development/python-modules/rdflib/default.nix
@@ -54,8 +54,7 @@ buildPythonPackage rec {
     pytestCheckHook
     setuptools
   ]
-  ++ optional-dependencies.networkx
-  ++ optional-dependencies.html;
+  ++ optional-dependencies.networkx;
 
   disabledTestPaths = [
     # requires network access
