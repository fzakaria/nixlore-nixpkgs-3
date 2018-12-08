From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flit: 1.0 -> 1.2.1
Date: Sat, 08 Dec 2018 01:40:45 +0000
Message-ID: <51674.c445419196@nixpkgs.nixlore.dev>
In-Reply-To: <51674@nixpkgs.nixlore.dev>
References: <51674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51674#issuecomment-445419196
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the following error on darwin https://gist.github.com/f81d5d423166629af2ac31dbe8e4b555, because the tests fail with /homeless-shelter; would you mind adding the following?
```diff
diff --git c/pkgs/development/python-modules/flit/default.nix i/pkgs/development/python-modules/flit/default.nix
index ecda1b5efad..7c64d9bd183 100644
--- c/pkgs/development/python-modules/flit/default.nix
+++ i/pkgs/development/python-modules/flit/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
   # Disable test that needs some ini file.
   # Disable test that wants hg
   checkPhase = ''
-    py.test -k "not test_invalid_classifier and not test_build_sdist"
+    HOME=$(mktemp -d) pytest -k "not test_invalid_classifier and not test_build_sdist"
   '';
 
   meta = {
```
