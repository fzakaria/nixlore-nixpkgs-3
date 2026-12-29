From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.numpy: remove dev outputs from runtime closure
Date: Tue, 29 Dec 2026 20:26:10 +0000
Message-ID: <609093.patch.de9d6590524b@nixpkgs.nixlore.dev>
In-Reply-To: <609093@nixpkgs.nixlore.dev>
References: <609093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609093/commits/de9d6590524b883060cf4f8e1d32f473df9346da
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpy/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index d1ae96e60386..ad08547f8aef 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   fetchpatch,
   python,
-  pythonAtLeast,
   buildPythonPackage,
   writeTextFile,
 
@@ -64,9 +63,11 @@ buildPythonPackage (finalAttrs: {
   ];
 
   postPatch = ''
-    # remove needless reference to full Python path stored in built wheel
+    # Remove build-time store paths from numpy.show_config(), as they would
+    # end up in the runtime closure
     substituteInPlace numpy/meson.build \
-      --replace-fail 'py.full_path()' "'python'"
+      --replace-fail 'py.full_path()' "'python'" \
+      --replace-fail "dep.get_variable('pcfiledir', default_value: 'unknown')" "'unknown'"
 
     # Test_POWER_Features::test_features - FileNotFoundError: [Errno 2] No such file or directory: '/bin/true'
     substituteInPlace numpy/_core/tests/test_cpu_features.py \
