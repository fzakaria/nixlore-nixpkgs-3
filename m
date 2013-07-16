From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: liblapack (and other packages) fails to build with cmake 2.8.11.2
Date: Tue, 16 Jul 2013 12:05:14 +0000
Message-ID: <762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/762
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned by @peti on https://github.com/NixOS/nixpkgs/pull/758, the package liblapack and others are failing on the check phase:
http://hydra.nixos.org/eval/950055
http://hydra.nixos.org/build/5543270/nixlog/2/raw

The liblapack error is related to a recent cmake patch which broke the `CTEST_CUSTOM_POST_TEST` property: http://cmake.org/gitweb?p=cmake.git;a=commitdiff;h=6187876dea89618044e200808bcae75a18bd40

This property is used during the CTest check phase (at the end of the the file CTestCustom.cmake.in) to call a python script:

``` cmake
SET(CTEST_CUSTOM_POST_TEST "./lapack_testing.py -s -d TESTING")
```

In its latest svn revision, the liblapack package still do not have any workaround for this problem. The problematic `CTEST_CUSTOM_POST_TEST` definition is still the same.

I am trying to change things on the cmake side by reverting the problematic commit (see the bug report on http://public.kitware.com/Bug/view.php?id=13887 if you want to participate) but this may take some time before being present in an official release (if my request is accepted). As the problematic commit is already in the 2.8.11.2 version of cmake which is now default in nixpkgs, we must find the cleanest workaround until everything works as expected.

Here are the solutions before having official fixes released in the related packages:
- Make a patch on cmake to revert the changes made by the problematic commit.
- Make patches on liblapack and every other packages having problems because of this commit.
- Disable the checkPhase on liblapack and every other packages having problems because of this commit.

Do someone have a favorite solution or an alternative?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/762
