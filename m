From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] python3Packages.thefuzz: unpin rapidfuzz
Date: Thu, 17 Dec 2026 22:36:35 +0000
Message-ID: <603980.patch.9f3b7d4b586c@nixpkgs.nixlore.dev>
In-Reply-To: <603980@nixpkgs.nixlore.dev>
References: <603980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603980/commits/9f3b7d4b586c144a17a937714fb76a011ddcc0ee
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217223635.OPipdK4GErHUGvbCjdAXGyjGIUXs4N_6oXEUmj2W_UA@z>

---
 pkgs/development/python-modules/thefuzz/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/thefuzz/default.nix b/pkgs/development/python-modules/thefuzz/default.nix
index 90490f0e76fd..5993b1e42d4b 100644
--- a/pkgs/development/python-modules/thefuzz/default.nix
+++ b/pkgs/development/python-modules/thefuzz/default.nix
@@ -5,6 +5,7 @@
   pytestCheckHook,
   hypothesis,
   levenshtein,
+  rapidfuzz,
   setuptools,
 }:
 
@@ -26,7 +27,14 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [ levenshtein ];
+  pythonRelaxDeps = [
+    "rapidfuzz"
+  ];
+
+  dependencies = [
+    levenshtein
+    rapidfuzz
+  ];
 
   nativeCheckInputs = [
     hypothesis
