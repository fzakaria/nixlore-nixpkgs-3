From: "Nathan van Doorn" <nathan@myrtlesoftware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: change alias from python2 to python3
Date: Thu, 19 Dec 2019 17:35:27 +0000
Message-ID: <76048.patch.7491f3efbdcb@nixpkgs.nixlore.dev>
In-Reply-To: <76048@nixpkgs.nixlore.dev>
References: <76048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76048/commits/7491f3efbdcb37cdd8c6c5ae36c5b2b5aa6318d3
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The end-of-life for python2 is coming up fast (1st of January 2020) and
as such I think we should be trying as hard as we can to discourage its
use in nixpkgs. Hopefully, anything using the unversioned alias
shouldn't depend too much on which version of python it winds up with,
but I'm sure this is going to break an awful lot of packages.
---
 doc/languages-frameworks/python.section.md | 2 +-
 pkgs/top-level/all-packages.nix            | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 9cb0e1eecc16..6d36efb323e2 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -499,7 +499,7 @@ and in this case the `python35` interpreter is automatically used.
 Versions 2.7, 3.5, 3.6 and 3.7 of the CPython interpreter are available as
 respectively `python27`, `python35`, `python36` and `python37`. The aliases
 `python2` and `python3` correspond to respectively `python27` and
-`python37`. The default interpreter, `python`, maps to `python2`. The PyPy
+`python37`. The default interpreter, `python`, maps to `python3`. The PyPy
 interpreters compatible with Python 2.7 and 3 are available as `pypy27` and
 `pypy3`, with aliases `pypy2` mapping to `pypy27` and `pypy` mapping to
 `pypy2`. The Nix expressions for the interpreters can be
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d05944a568f3..287d70836202 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9211,7 +9211,7 @@ in
   # Python interpreters. All standard library modules are included except for tkinter, which is
   # available as `pythonPackages.tkinter` and can be used as any other Python package.
   # When switching these sets, please update docs at ../../doc/languages-frameworks/python.md
-  python = python2;
+  python = python3;
   python2 = python27;
   python3 = python37;
   pypy = pypy2;
