From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/43] Numerical computing overhaul
Date: Thu, 04 Jun 2015 23:05:01 +0000
Message-ID: <8182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8182
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a big overhaul of our numerical computing packages. The biggest change is replacing ATLAS with OpenBLAS in the following packages:
- suitesparse
- arpack
- julia
- hmatrix
- R
- numpy and scipy

This will decrease build times. Dynamic architecture detection improves performance on all platforms.

Some of these packages previously experienced segfaults when built with OpenBLAS due to its use of 64-bit integers in the BLAS and LAPACK interfaces. (Standard BLAS and LAPACK use 32-bit integers, even on 64-bit platforms.) We now build two versions of OpenBLAS; `openblas` uses platform-native integers, while `openblasCompat` uses 32-bit integers to be compatible with standard BLAS and LAPACK. Packages that depend on OpenBLAS natively (suitesparse, arpack, and julia) now use platform-native integers. Packages that depend on BLAS and LAPACK generically (hmatrix, R, numpy, and scipy) use 32-bit integers still.

@peti I use hmatrix myself extensively; I have tested these changes on my code without incident. I do not use R myself, but its tests continue to pass with these changes. For numpy and scipy, I have checked the short tests in #6772, but done no extensive testing.

I have improved the suitesparse package so that now it also builds shared libraries.

@7c6f434c I think you are listed as the maintainer of Julia. This PR includes a significant refactoring of the expression for `julia03`. There were several unused dependencies, which I removed. I also removed almost all of the private libraries in favor of the system versions. I updated to julia-0.3.9, released recently. Because suitesparse now provides shared libraries, I removed that step from the Julia build. I also changed the expression style in places to match the rest of Nixpkgs better. If any of these changes are a problem for you, I am happy to revert them, please just let me know. Also, can we drop `julia02`? That would also allow us to drop the old version of suitesparse.

I don't want to drop any huge changes on the other maintainers, so I will wait 48 hours before merging this, to see if there are any complaints.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8182
base-commit: 514a9fdf878a65bca0e329cbb733070f3bd0ab0f
