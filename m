From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.affine: 2.4.0 -> 3.0.1
Date: Wed, 23 Dec 2026 13:59:08 +0000
Message-ID: <606222.c7995337455@nixpkgs.nixlore.dev>
In-Reply-To: <606222@nixpkgs.nixlore.dev>
References: <606222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606222#issuecomment-7995337455
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606222`
Commit: `8f658e2df70758a574eaab005edd560858a96838`

---
### `x86_64-linux`

  :x: 22 packages failed to build:

- python313Packages.async-geotiff
- python313Packages.async-tiff
- python313Packages.morecantile
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.osmnx
- python313Packages.rasterio
- python313Packages.rio-stac
- python313Packages.rio-tiler
- python313Packages.rioxarray
- python314Packages.async-geotiff
- python314Packages.async-tiff
- python314Packages.morecantile
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.odc-stac
- python314Packages.osmnx
- python314Packages.rasterio
- python314Packages.rio-stac
- python314Packages.rio-tiler
- python314Packages.rioxarray

  :white_check_mark: 2 packages built:

- python313Packages.affine
- python314Packages.affine

---

python313Packages.rasterio
<pre>
tests/test_merge.py::test_complex_merge
tests/test_merge.py::test_complex_nodata
  /build/source/tests/test_merge.py:25: PendingDeprecationWarning: Use `@` matmul instead of `*` mul operator for matrix multiplication
    t2 = transform * transform.translation(0, 3)

tests/test_rio_blocks.py::test_windows_sequence
tests/test_rio_blocks.py::test_windows
tests/test_rio_blocks.py::test_windows_indent
tests/test_rio_blocks.py::test_windows_compact
tests/test_rio_blocks.py::test_windows_exception
tests/test_rio_blocks.py::test_windows_projected
tests/test_rio_blocks.py::test_windows_precision
  /nix/store/ri06wd5qxmc3sh1dz1csdd7js3cy286p-python3.13-rasterio-1.5.1/lib/python3.13/site-packages/rasterio/rio/blocks.py:147: DeprecationWarning: &#x27;get_text_stream&#x27; is deprecated and will be removed in Click 9.0.
    output, &#x27;w&#x27;) if output else click.get_text_stream(&#x27;stdout&#x27;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_merge.py::test_complex_nodata - PendingDeprecationWarning: Use `@` matmul instead of `*` mul operator for matrix multiplication
= 1 failed, 1591 passed, 7 skipped, 389 deselected, 8 xfailed, 5 xpassed, 6917 warnings in 19.21s =</pre>

python314Packages.rasterio
<pre>  SystemError: &lt;built-in method __new__ of type object at 0x7ffff7e74d80&gt; returned a result with an exception set

  The above exception was the direct cause of the following exception:

  Traceback (most recent call last):
    File &quot;/nix/store/sg0hxkkb6h3059mqrz3f5jf2hal4lljr-python3.14-hypothesis-6.168.1/lib/python3.14/site-packages/hypothesis/internal/conjecture/junkdrawer.py&quot;, line 497, in gc_callback
      now = _perf_counter()
  SystemError: &lt;built-in function perf_counter&gt; returned a result with an exception set

    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

tests/test_write.py::test_wplus_transform
  /build/source/tests/test_write.py:370: PendingDeprecationWarning: Use `@` matmul instead of `*` mul operator for matrix multiplication
    transform = affine.Affine.translation(10.0, 10.0) * affine.Affine.scale(0.5, -0.5)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_merge.py::test_complex_nodata - PendingDeprecationWarning: Use `@` matmul instead of `*` mul operator for matrix multiplication
= 1 failed, 1591 passed, 7 skipped, 389 deselected, 8 xfailed, 5 xpassed, 6918 warnings in 19.84s =</pre>
