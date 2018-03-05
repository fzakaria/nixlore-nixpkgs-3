From: "Adrien Devresse" <adrien.devresse@epfl.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix a dirty hack in the python wheel extractor that did not work if any "-" char exist in the nix store path....
Date: Mon, 05 Mar 2018 12:39:47 +0000
Message-ID: <36339.patch.1d5c67c62057@nixpkgs.nixlore.dev>
In-Reply-To: <36339@nixpkgs.nixlore.dev>
References: <36339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36339/commits/1d5c67c6205703018d89c09abd72389f64768d32
X-GitHub-Login: adevress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/build-python-package-wheel.nix       | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/build-python-package-wheel.nix b/pkgs/development/interpreters/python/build-python-package-wheel.nix
index 7be0a4c304a3..844d20038b4a 100644
--- a/pkgs/development/interpreters/python/build-python-package-wheel.nix
+++ b/pkgs/development/interpreters/python/build-python-package-wheel.nix
@@ -8,7 +8,8 @@
 attrs // {
   unpackPhase = ''
     mkdir dist
-    cp $src dist/"''${src#*-}"
+    wheel_filename="$(basename $src)"
+    cp $src dist/"''${wheel_filename#*-}"
   '';
 
   # Wheels are pre-compiled
@@ -17,4 +18,4 @@ attrs // {
 
   # Wheels don't have any checks to run
   doCheck = attrs.doCheck or false;
-}
\ No newline at end of file
+}
