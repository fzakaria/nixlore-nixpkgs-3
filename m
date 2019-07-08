From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pydot_ng: fix graphviz path and tests (fixes #64461)
Date: Mon, 08 Jul 2019 23:51:55 +0000
Message-ID: <64462.r259209756@nixpkgs.nixlore.dev>
In-Reply-To: <64462@nixpkgs.nixlore.dev>
References: <64462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64462#pullrequestreview-259209756
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, i would just modify the path before running the tests. Here's the diff i came up with (builds with py2 and py3):

  My diff :)
```
diff --git a/pkgs/development/python-modules/pydot_ng/default.nix b/pkgs/development/python-modules/pydot_ng/default.nix
index ba754e9959b..c61aca9d22b 100644
--- a/pkgs/development/python-modules/pydot_ng/default.nix
+++ b/pkgs/development/python-modules/pydot_ng/default.nix
@@ -5,6 +5,7 @@
 , pytest
 , unittest2
 , pkgs
+, mock
 }:

 buildPythonPackage rec {
@@ -16,12 +17,11 @@ buildPythonPackage rec {
     sha256 = "8c8073b97aa7030c28118961e2c6c92f046e4cb57aeba7df87146f7baa6530c5";
   };

-  buildInputs = [ pytest unittest2 ];
+  checkInputs = [ pytest unittest2 mock ];
   propagatedBuildInputs = [ pkgs.graphviz pyparsing ];

   checkPhase = ''
-    mkdir test/my_tests
-    py.test test
+    PATH=$PATH:${pkgs.graphviz}/bin pytest test
   '';

   meta = with stdenv.lib; {
```
This should also allow you to drop the patch, which should help with version bumps in the future since we don't have to worry about exact text, but rather a more fundamental assumption like the dot executable being on the path.
