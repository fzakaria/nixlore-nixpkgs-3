From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.numpy: remove references to .dev outputs
Date: Tue, 29 Dec 2026 10:50:52 +0000
Message-ID: <608874.patch.9ea3dbf505e5@nixpkgs.nixlore.dev>
In-Reply-To: <608874@nixpkgs.nixlore.dev>
References: <608874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608874/commits/9ea3dbf505e5ae1c42663ce112def7cea8fa613c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: kilianar <mail@kilianar.de>
---
 pkgs/development/python-modules/numpy/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index 31d968466728..b1b7ab6e99c8 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -63,8 +63,10 @@ buildPythonPackage (finalAttrs: {
   ];
 
   postPatch = ''
-    # remove needless reference to full Python path stored in built wheel
+    # remove needless reference to build deps & full Python path stored
+    # in built wheel
     substituteInPlace numpy/meson.build \
+      --replace-fail "dep.get_variable('pcfiledir', default_value: 'unknown')" "'unknown'" \
       --replace-fail 'py.full_path()' "'python'"
 
     # Test_POWER_Features::test_features - FileNotFoundError: [Errno 2] No such file or directory: '/bin/true'
