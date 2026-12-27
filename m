From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.optiland: 0.7.0 -> 0.7.1
Date: Sun, 27 Dec 2026 01:22:50 +0000
Message-ID: <606405.c8108557500@nixpkgs.nixlore.dev>
In-Reply-To: <606405@nixpkgs.nixlore.dev>
References: <606405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606405#issuecomment-8108557500
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606405`
Commit: `57326971883ea08c617c5084d5a7a123c61ebf2a`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- python314Packages.optiland
- optiland
- python313Packages.optiland

---
### `aarch64-linux`

  ❌ 3 packages failed to build:

- python314Packages.optiland
- optiland
- python313Packages.optiland

---

python314Packages.optiland
<pre>tests/test_fileio/test_oslo_roundtrip.py::test_oslo_roundtrip_nao
  /build/source/tests/test_fileio/test_oslo_roundtrip.py:39: DeprecationWarning: Optic.add_surface is deprecated and will be removed in v0.8.0; use optic.surfaces.add() instead.
    optic.add_surface(index=0, radius=be.inf, thickness=100)

tests/test_fileio/test_oslo_roundtrip.py::test_oslo_roundtrip_nao
  /build/source/tests/test_fileio/test_oslo_roundtrip.py:40: DeprecationWarning: Optic.add_surface is deprecated and will be removed in v0.8.0; use optic.surfaces.add() instead.
    optic.add_surface(

tests/test_fileio/test_oslo_roundtrip.py::test_oslo_roundtrip_nao
  /build/source/tests/test_fileio/test_oslo_roundtrip.py:43: DeprecationWarning: Optic.add_surface is deprecated and will be removed in v0.8.0; use optic.surfaces.add() instead.
    optic.add_surface(index=2, radius=-10.0, thickness=20.0)

tests/test_fileio/test_oslo_roundtrip.py::test_oslo_roundtrip_nao
  /build/source/tests/test_fileio/test_oslo_roundtrip.py:44: DeprecationWarning: Optic.add_surface is deprecated and will be removed in v0.8.0; use optic.surfaces.add() instead.
    optic.add_surface(index=3)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_abbe_lens_interaction_model.py::TestAbbeLensOptimization::test_optimize_to_perpendicular_rays[backend=torch] - assert tensor(2.0915e-08, dtype=torch.float64, grad_fn=&lt;StdBackward0&gt;) &gt; 0.2
= 1 failed, 19064 passed, 401 skipped, 2 xfailed, 2519 warnings in 362.68s (0:06:02) =</pre>

python313Packages.optiland
<pre>tests/test_fileio/test_oslo_roundtrip.py::test_oslo_roundtrip_nao
  /build/source/tests/test_fileio/test_oslo_roundtrip.py:39: DeprecationWarning: Optic.add_surface is deprecated and will be removed in v0.8.0; use optic.surfaces.add() instead.
    optic.add_surface(index=0, radius=be.inf, thickness=100)

tests/test_fileio/test_oslo_roundtrip.py::test_oslo_roundtrip_nao
  /build/source/tests/test_fileio/test_oslo_roundtrip.py:40: DeprecationWarning: Optic.add_surface is deprecated and will be removed in v0.8.0; use optic.surfaces.add() instead.
    optic.add_surface(

tests/test_fileio/test_oslo_roundtrip.py::test_oslo_roundtrip_nao
  /build/source/tests/test_fileio/test_oslo_roundtrip.py:43: DeprecationWarning: Optic.add_surface is deprecated and will be removed in v0.8.0; use optic.surfaces.add() instead.
    optic.add_surface(index=2, radius=-10.0, thickness=20.0)

tests/test_fileio/test_oslo_roundtrip.py::test_oslo_roundtrip_nao
  /build/source/tests/test_fileio/test_oslo_roundtrip.py:44: DeprecationWarning: Optic.add_surface is deprecated and will be removed in v0.8.0; use optic.surfaces.add() instead.
    optic.add_surface(index=3)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_abbe_lens_interaction_model.py::TestAbbeLensOptimization::test_optimize_to_perpendicular_rays[backend=torch] - assert tensor(2.0915e-08, dtype=torch.float64, grad_fn=&lt;StdBackward0&gt;) &gt; 0.2
= 1 failed, 19064 passed, 401 skipped, 2 xfailed, 2443 warnings in 276.73s (0:04:36) =</pre>

---

python314Packages.optiland
<pre>tests/test_analysis.py::TestRadiantIntensity::test_view_intensity[backend=torch]
tests/test_analysis.py::TestRadiantIntensity::test_view_intensity_cross_section[backend=numpy]
tests/test_analysis.py::TestRadiantIntensity::test_view_intensity_cross_section[backend=torch]
tests/test_analysis.py::TestRadiantIntensity::test_view_intensity_normalize[backend=numpy]
tests/test_analysis.py::TestRadiantIntensity::test_view_intensity_normalize[backend=torch]
  /build/source/optiland/analysis/intensity.py:719: UserWarning: FigureCanvasAgg is non-interactive, and thus cannot be shown
    plt.show()

tests/test_vectorial_huygens.py::test_vectorial_view_runs[backend=numpy]
tests/test_vectorial_huygens.py::test_vectorial_view_runs[backend=torch]
  /build/source/tests/test_vectorial_huygens.py:249: UserWarning: The PSF view has a high oversampling factor (4.27). Results may be inaccurate.
    fig, _ = psf.view()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_abbe_lens_interaction_model.py::TestAbbeLensOptimization::test_optimize_to_perpendicular_rays[backend=torch] - assert tensor(2.0915e-08, dtype=torch.float64, grad_fn=&lt;StdBackward0&gt;) &gt; 0.2
FAILED tests/nonsequential/validation/test_invariant_batch_independence.py::test_bit_identical_across_batch_sizes - TypeError: sum(): argument &#x27;input&#x27; (position 1) must be Tensor, not numpy.n...
FAILED tests/nonsequential/validation/test_invariant_batch_independence.py::test_bounded_splitting_agrees_statistically_across_batch_sizes - TypeError: sum(): argument &#x27;input&#x27; (position 1) must be Tensor, not numpy.n...
= 3 failed, 19062 passed, 401 skipped, 2 xfailed, 2442 warnings in 785.06s (0:13:05) =
/build/pytorch/third_party/ideep/mkl-dnn/third_party/xbyak_aarch64/src/util_impl_linux.h, 477: Can&#x27;t open MIDR_EL1 sysfs entry</pre>

python313Packages.optiland
<pre>tests/test_analysis.py::TestRadiantIntensity::test_view_intensity[backend=torch]
tests/test_analysis.py::TestRadiantIntensity::test_view_intensity_cross_section[backend=numpy]
tests/test_analysis.py::TestRadiantIntensity::test_view_intensity_cross_section[backend=torch]
tests/test_analysis.py::TestRadiantIntensity::test_view_intensity_normalize[backend=numpy]
tests/test_analysis.py::TestRadiantIntensity::test_view_intensity_normalize[backend=torch]
  /build/source/optiland/analysis/intensity.py:719: UserWarning: FigureCanvasAgg is non-interactive, and thus cannot be shown
    plt.show()

tests/test_vectorial_huygens.py::test_vectorial_view_runs[backend=numpy]
tests/test_vectorial_huygens.py::test_vectorial_view_runs[backend=torch]
  /build/source/tests/test_vectorial_huygens.py:249: UserWarning: The PSF view has a high oversampling factor (4.27). Results may be inaccurate.
    fig, _ = psf.view()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_abbe_lens_interaction_model.py::TestAbbeLensOptimization::test_optimize_to_perpendicular_rays[backend=torch] - assert tensor(2.0915e-08, dtype=torch.float64, grad_fn=&lt;StdBackward0&gt;) &gt; 0.2
FAILED tests/nonsequential/validation/test_benchmark_window_transmittance.py::test_window_transmittance_matches_closed_form[N-BK7] - RuntimeError: Can&#x27;t call numpy() on Tensor that requires grad. Use tensor.d...
FAILED tests/nonsequential/validation/test_benchmark_window_transmittance.py::test_window_transmittance_matches_closed_form[SF11] - RuntimeError: Can&#x27;t call numpy() on Tensor that requires grad. Use tensor.d...
= 3 failed, 19062 passed, 401 skipped, 2 xfailed, 2459 warnings in 575.51s (0:09:35) =
/build/pytorch/third_party/ideep/mkl-dnn/third_party/xbyak_aarch64/src/util_impl_linux.h, 477: Can&#x27;t open MIDR_EL1 sysfs entry</pre>
