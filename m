From: "dylex" <dylex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: wrong hash for cypari2 patch
Date: Thu, 14 Feb 2019 20:17:22 +0000
Message-ID: <55780.c463777873@nixpkgs.nixlore.dev>
In-Reply-To: <55780@nixpkgs.nixlore.dev>
References: <55780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55780#issuecomment-463777873
X-GitHub-Login: dylex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those seem to be the same link.  I believe the file it's actually grabbing is https://git.sagemath.org/sage.git/rawdiff?id2=8.6.rc1&id=cd62d45bcef93fb4f7ed62609a46135e6de07051
This still appears to have some real (but probably unimportant) differences:
```diff
@@ -1,23 +1,3 @@
---- a/build/pkgs/cypari/checksums.ini
-+++ b/build/pkgs/cypari/checksums.ini
-@@ -1,4 +1,4 @@
- tarball=cypari2-VERSION.tar.gz
--sha1=26820d83ecb73555ddfb41b78ee87a3baff0bfbc
--md5=32f123679b6fc47c6713be2d9e0d2407
--cksum=4086011827
-+sha1=d25249b03ff0a0a2c15db0a33c94107b63c8a330
-+md5=8bfa43eea70fe6164c5be8453ff9f5ad
-+cksum=1869595633
---- a/build/pkgs/cypari/package-version.txt
-+++ b/build/pkgs/cypari/package-version.txt
-@@ -1 +1 @@
--1.3.1
-+2.0.3
---- a/build/pkgs/cypari/spkg-check
-+++ b/build/pkgs/cypari/spkg-check
-@@ -1 +1 @@
--cd src && $MAKE check
-+cd src && $MAKE check PYTHON=sage-python23
 --- a/src/sage/matrix/matrix_integer_dense.pxd
 +++ b/src/sage/matrix/matrix_integer_dense.pxd
 @@ -30,6 +30,5 @@
```

I also saw that the new file is incorrectly and randomly truncated, which seems to be some kind of caching problem with their server -- subtly altering the request temporarily fixes it, and I believe the `0h9aj...` hash is for the untruncated file.
