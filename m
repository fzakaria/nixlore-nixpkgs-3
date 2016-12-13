From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildPythonPackage: install builds reproducibly
Date: Tue, 13 Dec 2016 13:33:16 +0000
Message-ID: <21120.patch.c1ef75a9257b@nixpkgs.nixlore.dev>
In-Reply-To: <21120@nixpkgs.nixlore.dev>
References: <21120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21120/commits/c1ef75a9257b6db1afa8461b2791b77c01d0e5f8
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without --build a temporary directory is created to unpack the wheel in.
We now set a directory instead.
---
 .../interpreters/python/build-python-package-common.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/build-python-package-common.nix b/pkgs/development/interpreters/python/build-python-package-common.nix
index 80d40013f157..2067fed0baa8 100644
--- a/pkgs/development/interpreters/python/build-python-package-common.nix
+++ b/pkgs/development/interpreters/python/build-python-package-common.nix
@@ -19,9 +19,9 @@ attrs // {
     export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
 
     pushd dist
-    ${bootstrapped-pip}/bin/pip install *.whl --no-index --prefix=$out --no-cache ${toString installFlags}
+    ${bootstrapped-pip}/bin/pip install *.whl --no-index --prefix=$out --no-cache ${toString installFlags} --build tmpbuild
     popd
 
     runHook postInstall
   '';
-}
\ No newline at end of file
+}
