From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] python3Packages.kneaddata: use structural unittest flag attributes
Date: Fri, 29 May 2026 05:29:12 +0000
Message-ID: <525430.patch.f09eceb3fa2e@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430/commits/f09eceb3fa2e34159b1d2298ea44fdf86b35a708
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kneaddata/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/kneaddata/default.nix b/pkgs/development/python-modules/kneaddata/default.nix
index 2106017bc72d..7411c9e034df 100644
--- a/pkgs/development/python-modules/kneaddata/default.nix
+++ b/pkgs/development/python-modules/kneaddata/default.nix
@@ -22,10 +22,8 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ unittestCheckHook ];
 
-  unittestFlags = [
-    "--start-directory=kneaddata/tests/"
-    "--pattern=*.py"
-  ];
+  unittestStartDir = "kneaddata/tests/";
+  unittestFilePattern = "*.py";
 
   pythonImportsCheck = [ "kneaddata" ];
 
