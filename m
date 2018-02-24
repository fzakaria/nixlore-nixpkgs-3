From: "timsears" <timsears@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fail to build scikit-learn. tests fail.
Date: Sat, 24 Feb 2018 02:23:06 +0000
Message-ID: <35436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35436
X-GitHub-Login: timsears
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Using scikitlearn in a nix shell. A test fails but it looks like a bug in the test code. The end of the build messages appears below. It actuall looks ok with small formatting differences. Maybe it's possible to disable some or all of the tests, Not sure how to do that.

~~~
File "/nix/store/iwqpvl1v6shi8wcdh6kcq46mp2qqcm7l-python3.6-scikit-learn-0.19.1/lib/python3.6/site-packages/sklearn/utils/__init__.py", line 327, in sklearn.utils.shuffle
Failed example:
    X_sparse.toarray()
Expected:
    array([[ 0.,  0.],
           [ 2.,  1.],
           [ 1.,  0.]])
Got:
    array([[0., 0.],
           [2., 1.],
           [1., 0.]])

>>  raise self.failureException(self.format_failure(<_io.StringIO object at 0x7fffd0465708>.getvalue()))

----------------------------------------------------------------------
Ran 8229 tests in 329.068s

FAILED (SKIP=62, failures=64)
builder for '/nix/store/vqvaypqx7vxv0qvi17dn8fm3yywd7gd6-python3.6-scikit-learn-0.19.1.drv' failed with exit code 1
error: build of '/nix/store/ml9p0q3gqa6g41af486b3ba81zl0lbhz-python3.6-tensorflow-1.5.0.drv', '/nix/store/vqvaypqx7vxv0qvi17dn8fm3yywd7gd6-python3.6-scikit-learn-0.19.1.drv' failed
~~~

### Steps to reproduce
1. Enter the following in shell.nix and run nix-shell
~~~
{ pkgs ?
(import <nixpkgs>) {} }:
with pkgs;

stdenv.mkDerivation {
  name = "MachineLearningEnv";
  buildInputs = [

    ]
    ++ (with python36Packages; [
    scikitlearn
    ]);
}
~~~

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.77, NixOS, 18.03.git.5402412 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.12pre5849_74f75c85`
 - channels(root): `""`
 - channels(timsears): `""`
 - nixpkgs: `/home/timsears/nixpkgs`

commit is e9fdcc9662557a57241150967ff5b9676d88d673
(a recent commit on the master branch)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35436
