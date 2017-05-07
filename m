From: "Arthur Noel" <arthur@0compute.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.setuptools_scm: 1.15.0 -> 1.15.6
Date: Sun, 07 May 2017 17:46:02 +0000
Message-ID: <25581.patch.71c0f5498ca0@nixpkgs.nixlore.dev>
In-Reply-To: <25581@nixpkgs.nixlore.dev>
References: <25581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25581/commits/71c0f5498ca03b1d21b1f1f353d5ef2bc19f5639
X-GitHub-Login: kingarrrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add missing dependencies
---
 pkgs/top-level/python-packages.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8ca3ace2083f..c8aa18fce4e1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21564,20 +21564,19 @@ in {
 
   setuptools_scm = buildPythonPackage rec {
     name = "setuptools_scm-${version}";
-    version = "1.15.0";
+    version = "1.15.6";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/s/setuptools_scm/${name}.tar.gz";
-      sha256 = "0bwyc5markib0i7i2qlyhdzxhiywzxbkfiapldma8m91m82jvwfs";
+      sha256 = "0pzvfmx8s20yrgkgwfbxaspz2x1g38qv61jpm0ns91lrb22ldas9";
     };
 
     buildInputs = with self; [ pip ];
+    propagatedBuildInputs = [ pkgs.gitMinimal ] ++ optional (!isPy3k) pkgs.mercurial;
     checkInputs = with self; [ pytest ];
-    # Seems to fail due to chroot
-    doCheck = false;
 
     checkPhase = ''
-      py.test
+      py.test ${optionalString isPy3k "-k 'not test_mercurial'"}
     '';
 
     meta = with stdenv.lib; {
