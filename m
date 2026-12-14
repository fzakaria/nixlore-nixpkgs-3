From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 14 Dec 2026 01:14:08 +0000
Message-ID: <598757.c7684343809@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#issuecomment-7684343809
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214011408.-yi6UDrfTJHGoavqirKzP06Gkh-dpb8x4T7TdMKeb_A@z>

G'day @anund,

Testing of `10a6c1a45181` is done on two GPUs. Summary below, most important first.

Correction to my last comment: the 48 rocblas failures also happen on 7.2.4 and 10.1, so they are **not** caused by 10.0.

## Results

- Full default build: 82 of 82 packages OK.
- Test suites from the default-target build, on an MI50 (gfx906) and a Radeon Pro W7500 (gfx1102):

| Suite | MI50 pass / fail | W7500 pass / fail |
|---|---|---|
| rocblas (quick + pre_checkin) | 592,664 / 48 | 594,345 / 42 |
| rocsolver (checkin_lapack) | 56,364 / 0 | 56,364 / 0 |
| hipblas | 47,358 / 0 | 47,357 / 0 |
| rocsparse | 45,407 / 0 | 45,397 / 0 |
| hipsparse | 32,154 / 0 | 32,154 / 0 |
| hipblaslt | n/a (no gfx906 target) | 14,007 / 0 (see 2) |
| hipsolver | 12,720 / 12 | 12,720 / 12 |
| rocprim | 10,320 / 0 | 9,560 / 0 |
| rocthrust | 7,935 / 0 | 7,933 / 0 |
| hipcub | 5,614 / 0 | 5,430 / 0 |
| rocrand | 2,512 / 1 | 2,513 / 0 |
| hiprand | 361 / 0 | 361 / 0 |
| rocfft (smoke) | 273 / 0 | 285 / 0 (see 1) |
| hipfft (smoke) | 188 / 0 | 201 / 0 (see 1) |

- rocblas: all 42 W7500 failures are among the MI50's 48 (gemv NaN f64 tests); the other 6 are gfx906 f64 gemm. The same 48 fail on 7.2.4 and 10.1.
- hipsolver: the 12 are the CSRRF tests, which only fail because they can't find their data; run next to the data they pass 12/12 on both cards.
- rocrand: the 1 MI50 failure is `config_dispatch_tests.config_selection`, gfx906 only.
- MIOpenDriver on the MI50 (built without composable_kernel): bnorm, conv x2, pool and dropout all verify.

## Findings

### 1. hipfft and rocfft test programs only have gfx906 code

On the W7500 this gave hipfft 134 failures and rocfft 4 (`hipErrorInvalidKernelFile` / wrong results). `clang-offload-bundler --list` shows only gfx906 in both programs: no GPU target is passed, so clang uses its default. The libraries themselves are fine.

```diff
--- a/pkgs/development/rocm-modules/10/hipfft/default.nix
+++ b/pkgs/development/rocm-modules/10/hipfft/default.nix
-  gpuTargets ? clr.localGpuTargets or [ ],
+  gpuTargets ? clr.localGpuTargets or clr.gpuTargets,
```

```diff
--- a/pkgs/development/rocm-modules/10/rocfft/default.nix
+++ b/pkgs/development/rocm-modules/10/rocfft/default.nix
       cmakeFlags = [
         (lib.cmakeFeature "SQLITE_USE_SYSTEM_PACKAGE" "ON")
+      ]
+      ++ lib.optionals (gpuTargets != [ ]) [
+        "-DGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
       ];
```

With these, the W7500 results are hipfft 201 / 0 and rocfft 285 / 0 (table above). The same gaps are in `7/` and on master, so this PR or a follow-up, whichever you prefer.

### 2. `hipblaslt-test` does not start

```
liblapack.so.3: undefined symbol: cherk_64_
```

`hipblaslt-test` needs `liblapack.so.3` and `libblas.so.3`. Its RUNPATH lists amd-blis before lapack-reference, and amd-blis ships a `libblas.so.3` symlink to BLIS, which has no `_64` symbols. lapack-reference's liblapack needs its own libblas. Putting lapack-reference's lib dir first fixes it:

```diff
--- a/pkgs/development/rocm-modules/10/hipblaslt/default.nix
+++ b/pkgs/development/rocm-modules/10/hipblaslt/default.nix
         mv $out/bin/hipblaslt_gtest.data $test/bin
+        # amd-blis also ships a libblas.so.3; liblapack needs lapack-reference's own
+        patchelf --set-rpath "${lapack-reference}/lib:$(patchelf --print-rpath $test/bin/hipblaslt-test)" \
+          $test/bin/hipblaslt-test
```

With the RUNPATH reordered, the W7500 result is 14,007 / 0. It is inside the `buildTests` block, so the main hipblaslt output does not change. There may be a cleaner way (e.g. a different BLAS/LAPACK pairing); your call. `7/` has the same inputs; I haven't checked it there.

PENDING: replace the last paragraph's first sentence once the l2 rebuild with this exact diff is tested.

### 3. Six impure tests use `rocmPackages.` instead of `rocmPackages_10.`

`testedPackage = "rocmPackages.…"` in:

- `clr/test-hiprtc-type-traits.nix:36`
- `clr/test-isa-compat.nix:52`
- `clr/test-opencl-cts.nix:10`
- `clr/test-rocm-smi.nix:11`
- `migraphx/test-migraphx-driver.nix:21`
- `miopen/test-runtime-compilation.nix:14`

### 4. FYI, upstream: rocblas HIP-graph test sometimes hangs on gfx906

`blas1_graph_check_f64_r_f64_r_f64_r_f64_r_20000_1_1_3` sometimes hangs until the test alarm (~650 s) on the MI50, with the machine idle. 20 rounds x 3 tries: 10.0 hung 1/3, 10.1 2/3, 7.2.4 0/3 (and 0 of 7 runs overall). Not seen on the W7500. Looks like a ROCm 10 / gfx906 issue, not packaging.

### 5. FYI, follow-up: gfx906-only builds

With `localGpuTargets = [ "gfx906" ]` and no other changes, hipblaslt fails at install (`cannot find .../build/Tensile/library`) and composable_kernel's conv instances fail (`No rule to make target 'device_conv1d_bwd_data_instance'`), so miopen fails too. Default builds are fine. Not for this PR.

All of the above was run and analysed with help from Claude Code; I checked the results.

Thanks!
Dave
