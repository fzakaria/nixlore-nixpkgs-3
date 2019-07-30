From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python2Packages.imbalanced-learn: fix build
Date: Tue, 30 Jul 2019 00:07:23 +0000
Message-ID: <65583.patch.b8cc75167642@nixpkgs.nixlore.dev>
In-Reply-To: <65583@nixpkgs.nixlore.dev>
References: <65583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65583/commits/b8cc75167642e65290d2675751adc22f6b4d2a10
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/imbalanced-learn/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/imbalanced-learn/default.nix b/pkgs/development/python-modules/imbalanced-learn/default.nix
index 9020d2cc12ce..9d1064b6c756 100644
--- a/pkgs/development/python-modules/imbalanced-learn/default.nix
+++ b/pkgs/development/python-modules/imbalanced-learn/default.nix
@@ -14,7 +14,11 @@ buildPythonPackage rec {
   checkPhase = ''
     export HOME=$PWD
     # skip some tests that fail because of minimal rounding errors
-    py.test imblearn --ignore=imblearn/metrics/classification.py
+    # or large dependencies
+    py.test imblearn -k 'not classification \
+                         and not _generator \
+                         and not _forest \
+                         and not wrong_memory'
     py.test doc/*.rst
   '';
 
