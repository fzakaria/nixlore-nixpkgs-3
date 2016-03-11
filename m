From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] detox: 0.9.3 -> 0.10.0
Date: Fri, 11 Mar 2016 12:07:28 +0000
Message-ID: <13835.patch.eba6e7d0b8f1@nixpkgs.nixlore.dev>
In-Reply-To: <13835@nixpkgs.nixlore.dev>
References: <13835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13835/commits/eba6e7d0b8f183f7daf75f12597898e6997a0964
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4156e9bd5c9b..08145ef16155 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3914,17 +3914,21 @@ in modules // {
 
 
   detox = self.buildPythonPackage rec {
-    name = "detox-0.9.3";
+    name = "detox-0.10.0";
 
     propagatedBuildInputs = with self; [ tox py eventlet ];
 
+    # detox does not yet officially supports Python 3:
+    # "detox runs only on python2.6 and python2.7" (in setup.py)
+    disabled = isPy3k;
+
     src = pkgs.fetchurl {
-      url = "https://pypi.python.org/packages/source/d/detox/detox-0.9.3.tar.gz";
-      sha256 = "39d48b6758c43ba579f694507d54da96931195eb1b72ad79b46f50af9520b2f3";
+      url = "https://pypi.python.org/packages/source/d/detox/${name}.tar.gz";
+      sha256 = "1v5sq3ak1b6388k1q31cd4pds56z76l2myvj022ncwv5lp109drk";
     };
 
     meta = {
-      description = "What is detox?";
+      description = "Distributed version of tox, a generic virtualenv management and test command line tool";
       homepage = http://bitbucket.org/hpk42/detox;
     };
   };
