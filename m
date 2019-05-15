From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypyPackages: enable sure (without checkPhase)
Date: Wed, 15 May 2019 12:09:32 +0000
Message-ID: <61541.patch.3c2114f16434@nixpkgs.nixlore.dev>
In-Reply-To: <61541@nixpkgs.nixlore.dev>
References: <61541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61541/commits/3c2114f1643451ba1b5536a589c1bc6a2c8f0311
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sure 1.4.6 added support for PyPy3, which the previous 1.2.x version
didn't support, but this wasn't fixed in the update from
12d4cc12ac4f53f38db19a4e8e78ebc7ba2ee042.

However, just fixing this results in a test failure; it looks like it's
a simple change in the internals of how PyPy throws some error messages,
but is otherwise benign, but hasn't been caught upstream yet.

======================================================================
FAIL: test_old_api.test_that_contains_none
that('foobar').contains(None)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/sure-1.4.11/sure/old.py", line 129, in raises
    self._src(*self._callable_args, **self._callable_kw)
  File "/build/sure-1.4.11/tests/test_old_api.py", line 548, in
assertions
    assert that(b'foobar' if PY2 else 'foobar').contains(None)
  File "/build/sure-1.4.11/sure/old.py", line 437, in contains
    assert what in self._src, '%r should be in %r' % (what, self._src)
TypeError: Can't convert 'NoneType' object to str implicitly

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File
"/nix/store/rmz3gqbdhb32zpsbn183lmd4ysajv88m-pypy3.5-nose-1.3.7/site-packages/nose/case.py",
line 197, in runTest
    self.test(*self.arg)
  File "/build/sure-1.4.11/tests/test_old_api.py", line 554, in
test_that_contains_none
    error_msg
  File "/build/sure-1.4.11/sure/old.py", line 153, in raises
    msg, err))
AssertionError: <function test_that_contains_none.<locals>.assertions at
0x0000000001f09420> raised TypeError, but the exception message does not
                    match.

EXPECTED:
'NoneType' does not have the buffer interface

GOT:
Can't convert 'NoneType' object to str implicitly
----------------------------------------------------------------------

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/development/python-modules/sure/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sure/default.nix b/pkgs/development/python-modules/sure/default.nix
index b4c5fdf4022e..18b28ba09cb0 100644
--- a/pkgs/development/python-modules/sure/default.nix
+++ b/pkgs/development/python-modules/sure/default.nix
@@ -10,13 +10,14 @@
 buildPythonPackage rec {
   pname = "sure";
   version = "1.4.11";
-  disabled = isPyPy;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "3c8d5271fb18e2c69e2613af1ad400d8df090f1456081635bd3171847303cdaa";
   };
 
+  doCheck = !isPyPy;
+
   buildInputs = [ rednose ];
   propagatedBuildInputs = [ six mock ];
 
