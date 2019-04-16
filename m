From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openblas: trouble with DYANAMIC_ARCH feature and bug in AVX512 code
Date: Tue, 16 Apr 2019 12:22:01 +0000
Message-ID: <59708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59708
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The AVX512 kernel on SKYLAKE-X CPUs seems to have a bug that produces wrong numbers (see https://github.com/xianyi/OpenBLAS/pull/2061). I ran into the bug when I tried to use CP2K (external derivation https://github.com/markuskowa/NixOS-QChem/tree/master/cp2k).

Seems also to affect `julia` (https://github.com/xianyi/OpenBLAS/issues/1955).

~~Unfortunately there is no simple solution available:~~
* ~~https://github.com/xianyi/OpenBLAS/pull/2061 turns off the problematic kernel but then even the unit tests in CP2K fail (which passed before) leaving openblas in a even more broken state.~~
* ~~Alternatively the problem could be solved by turning off `DYANAMIC_ARCH` but then compilation fails with `TARGET="ATHLON"`. `TARGET="NEHALEM"` or  `TARGET="HASWELL"` seems to work but this might break `openblas` on older system (> ~8-10 years old)~~.
* ~~Waiting for openblas 0.3.6 might be the best option (?)~~

The problem can be solved by setting `NO_AVX512` in the make flags.

Using the `DYANAMIC_ARCH` feature has another unwanted side effect on some SKYLAKE CPUs. Heavy utilization of  AVX512 instructions can lead to a drastic reduction in CPU clock frequency. On models like the Xeon Scalable Silver which have only one AVX512 unit per core (e.g. 2.2 GHz -> 1.4 GHz), this can lead to significantly slower code. For example a 20 core linpack benchmark (HPL) on a dual CPU Xeon Silver 4114 system yields **400 GFlops with AVX512 turned on** and **570 GFlops with AVX512 disabled** (use AVX2 instead). Note that MKL has a similar problem (https://software.intel.com/en-us/forums/intel-math-kernel-library/topic/776894).

### Steps to reproduce
* Use `dgemm` function on a Skylake series CPUs (?)

## Technical details
* openblas 0.3.5
* affects NixOS 19.03 and nixpkgs-unstable

CC @costrouc @dtzWill @ttuegel @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59708
