From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] pythonPackages.logilab_astng: refactor move to python-modules
Date: Mon, 15 Oct 2018 17:15:29 +0000
Message-ID: <48471.patch.09a1e93fb1c4@nixpkgs.nixlore.dev>
In-Reply-To: <48471@nixpkgs.nixlore.dev>
References: <48471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48471/commits/09a1e93fb1c4191c3df80b2fe690ceb7141e147a
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 95fdad4faec2..df22958c8043 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1958,18 +1958,8 @@ in {
 
   PyLTI = callPackage ../development/python-modules/pylti { };
 
-  logilab_astng = buildPythonPackage rec {
-    name = "logilab-astng-0.24.3";
   lmdb = callPackage ../development/python-modules/lmdb { };
 
-    src = pkgs.fetchurl {
-      url = "http://download.logilab.org/pub/astng/${name}.tar.gz";
-      sha256 = "0np4wpxyha7013vkkrdy54dvnil67gzi871lg60z8lap0l5h67wn";
-    };
-
-    propagatedBuildInputs = with self; [ logilab_common ];
-  };
-
   lpod = buildPythonPackage rec {
     version = "1.1.7";
     name = "python-lpod-${version}";
@@ -1977,6 +1967,7 @@ in {
     disabled = isPy3k;
 
     propagatedBuildInputs = with self; [ lxml docutils pillow ];
+  logilab_astng = callPackage ../development/python-modules/logilab_astng { };
 
     src = pkgs.fetchFromGitHub {
       owner = "lpod";
