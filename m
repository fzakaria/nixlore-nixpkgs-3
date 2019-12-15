From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.Babel: Fix use of glibcLocales, skip musl tests. Fixes #74904.
Date: Sun, 15 Dec 2019 02:34:45 +0000
Message-ID: <75676.patch.9cfb48061de1@nixpkgs.nixlore.dev>
In-Reply-To: <75676@nixpkgs.nixlore.dev>
References: <75676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75676/commits/9cfb48061de1808d26f0ff48a5a94e658b2e78fd
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failure:

    File "/build/Babel-2.7.0/babel/messages/pofile.py", line 325, in _invalid_pofile
      print(u"WARNING: Problem on line {0}: {1}".format(lineno + 1, line))
    UnicodeEncodeError: 'ascii' codec can't encode character u'\xe0' in position 84: ordinal not in range(128)

occurs in either of these cases:

* glibc is used and `glibcLocales` is not a `buildInput`
* musl is used and tests are run

`python3Packages.Babel` does not have this problem, on either glibc
or musl.

I also found that the `preCheck` `export LC_ALL="en_US.UTF-8"` is not
necessary in any case.

With this commit,

    python27Packages.Babel
    python3Packages.Babel
    pkgsMusl.python27Packages.Babel
    pkgsMusl.python3Packages.Babel

all build.
---
 .../python-modules/Babel/default.nix            | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/Babel/default.nix b/pkgs/development/python-modules/Babel/default.nix
index 97b352578209..7aa743c06b2a 100644
--- a/pkgs/development/python-modules/Babel/default.nix
+++ b/pkgs/development/python-modules/Babel/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, buildPythonPackage, fetchPypi, pytz, pytest, freezegun, glibcLocales }:
+{ stdenv, lib, buildPythonPackage, fetchPypi, pytz, pytest, freezegun, isPy3k, glibcLocales }:
 
 buildPythonPackage rec {
   pname = "Babel";
@@ -11,13 +11,16 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ pytz ];
 
-  checkInputs = [ pytest freezegun glibcLocales ];
+  checkInputs = [ pytest freezegun ]
+    # Without this, tests fail with a unicode error on Python < 3
+    # (checked with 2.7) if glibc is used, see:
+    # https://github.com/NixOS/nixpkgs/issues/74904
+    ++ lib.optionals (!isPy3k && stdenv.hostPlatform.libc == "glibc") [ glibcLocales ];
 
-  doCheck = !stdenv.isDarwin;
-
-  preCheck = ''
-    export LC_ALL="en_US.UTF-8"
-  '';
+  doCheck = !stdenv.isDarwin
+    # Test failure on musl when Python < 3 (checked with 2.7) is used:
+    # https://github.com/NixOS/nixpkgs/issues/74904 (like above).
+    && !(stdenv.hostPlatform.isMusl && !isPy3k);
 
   meta = with lib; {
     homepage = http://babel.edgewall.org;
