From: "thinkpad20" <thinkpad20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Test suites and working OSX builds for numpy and scipy
Date: Thu, 28 May 2015 18:56:19 +0000
Message-ID: <8045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8045
X-GitHub-Login: thinkpad20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on #8042.

This does a few things:
- No longer using `doCheck = false` for numpy and scipy. Wrote a `checkPhase` that will run through the test suites of these apps.
- Creating a `site.cfg` which will instruct numpy/scipy to use atlas.
  - This is essential for OS X, because the way that the dependency checker for numpy works (see [here](https://github.com/numpy/numpy/blob/467d4e16d77a2e7c131aac53c639e82b754578c7/numpy/distutils/system_info.py#L1509)), it will prioritize the impure detection of the `Accelerate` framework over the `BLAS` and `LAPACK` directives that the current derivation uses.
- Using `atlasWithLapack` as input.
  - This is preferable because, in the existing nixpkgs, liblapack depends on atlas anyway, which means that not only was this expensive dependency being built, it wasn't even being used.
  - If no lapack is present in atlas, numpy will not find it on its own (or I haven't figured out how to make it), but if atlas is built with lapack, it will find it OK.
  - Using `openblas` as we have done previously causes segfaults in numpy's test suite.
- Both packages build successfully (including of course their test suites) on OS X.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8045
base-commit: 2927efe62e02f3a397b105c7c7d7ae77f43d4d01
