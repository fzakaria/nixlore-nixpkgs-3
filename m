From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] Revert "python.pkgs.backports_weakref: init at 1.0rc1"
Date: Sun, 10 Sep 2017 13:45:45 +0000
Message-ID: <29205.patch.2df59769ab1e@nixpkgs.nixlore.dev>
In-Reply-To: <29205@nixpkgs.nixlore.dev>
References: <29205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29205/commits/2df59769ab1e6585fd61a98534194d95d8e5c213
X-GitHub-Login: gwitmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c3b9eca87621f9102eba844c2f89ff4c34944202.

It's already in the tree on master. For some reason nox-review hasn't caught that.
---
 pkgs/top-level/python-packages.nix | 22 ----------------------
 1 file changed, 22 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 50f7311e7cc5..0068e3454645 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1222,28 +1222,6 @@ in {
 
   backports_unittest-mock = callPackage ../development/python-modules/backports_unittest-mock {};
 
-  backports_weakref = buildPythonPackage rec {
-    name = "backports.weakref-${version}";
-    version = "1.0rc1";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/b/backports.weakref/${name}.tar.gz";
-      sha256 = "14i8m3lspykdfpzf50grij3z286j9q8f32f2bnwdicv659qvy4w8";
-    };
-
-    buildInputs = with self; [ setuptools_scm ];
-
-    checkPhase = ''
-      ${python.interpreter} -m unittest discover
-    '';
-
-    meta = {
-      homepage = "https://github.com/pjdelport/backports.weakref";
-      license = licenses.psfl;
-      description = "Backport of new features in Python's weakref module";
-    };
-  };
-
   babelfish = buildPythonPackage rec {
     version = "0.5.5";
     name = "babelfish-${version}";
