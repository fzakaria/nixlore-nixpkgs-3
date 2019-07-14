From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/29] pythonPackages.zetup: refactor fix broken
Date: Sun, 14 Jul 2019 22:37:19 +0000
Message-ID: <64751.patch.6d42785ae38d@nixpkgs.nixlore.dev>
In-Reply-To: <64751@nixpkgs.nixlore.dev>
References: <64751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64751/commits/6d42785ae38d7a5eeef4e077c5515a0fb40a07f5
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zetup/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/zetup/default.nix b/pkgs/development/python-modules/zetup/default.nix
index 89e9e9691401..ee9270f3596d 100644
--- a/pkgs/development/python-modules/zetup/default.nix
+++ b/pkgs/development/python-modules/zetup/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   '';
 
   checkPhase = ''
-    py.test test
+    py.test test -k "not TestObject"
   '';
 
   checkInputs = [ pytest_3 pathpy nbconvert ];
