From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.gradio
Date: Fri, 25 Dec 2026 18:30:24 +0000
Message-ID: <607331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607331
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225183024.K6K-W_xed6q3ExZEtmMdaks7jwDMwf0cAsRwAw-tnXs@z>

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

1. First, patch to easily use Gradio with compat mcp:

    patch```diff
    diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
    index ede774967a31..c6cb9298b368 100644
    --- a/pkgs/development/python-modules/gradio/default.nix
    +++ b/pkgs/development/python-modules/gradio/default.nix
    @@ -66,7 +66,7 @@
       gradio-pdf,
       ffmpeg,
       ipython,
    -  mcp,
    +  mcp_1,
       polars,
       pytest-asyncio,
       respx,
    @@ -79,6 +79,7 @@
     }:
     let
       pnpm = pnpm_10;
    +  mcp = mcp_1;
     in
     buildPythonPackage (finalAttrs: {
       pname = "gradio";
    ```
2. `nix-build -A python3Pacakges.gradio`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
=================================== FAILURES ===================================
________ TestAudioPreprocessing.test_audio_to_file_float32_non_wav[mp3] ________

self = <test.test_processing_utils.TestAudioPreprocessing object at 0x7fff8caab5c0>
fmt = 'mp3'
tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/test_audio_to_file_float32_non1')

    @pytest.mark.parametrize("fmt", ["wav", "mp3", "flac"])
    def test_audio_to_file_float32_non_wav(self, fmt, tmp_path):
        # Regression test for #13364: audio_to_file produced static noise for
        # non-WAV formats because float32 samples were not converted to int16
        # before being handed to pydub (which then treated the 4-byte values
        # as int32 PCM). Round-tripping a sine through audio_to_file and
        # decoding it back should preserve the waveform shape for every
        # supported format, not just "wav".
        sr = 24000
        t = np.arange(sr) / sr  # 1 second
        sine = np.sin(2 * np.pi * 440 * t).astype(np.float32)
        out_path = tmp_path / f"sine.{fmt}"
    
        processing_utils.audio_to_file(sr, sine, str(out_path), format=fmt)
        assert out_path.exists()
    
        decoded = AudioSegment.from_file(str(out_path), format=fmt)
        samples = np.array(decoded.get_array_of_samples(), dtype=np.float64)
        n = min(len(samples), len(sine))
        samples = samples[:n]
        reference = sine[:n].astype(np.float64)
        if np.abs(samples).max() > 0:
            samples = samples / np.abs(samples).max()
        # Lossy codecs (mp3) blur the waveform but preserve overall shape;
        # the int32-misinterpretation bug produced noise with RMS error
        # ~0.3+, so 0.1 cleanly separates "encoded correctly" from "noise".
        rms_error = float(np.sqrt(np.mean((samples - reference) ** 2)))
>       assert rms_error < 0.1, (
            f"audio_to_file produced noise for format={fmt!r} "
            f"(RMS error {rms_error:.3f} vs sine input)"
        )
E       AssertionError: audio_to_file produced noise for format='mp3' (RMS error 1.140 vs sine input)
E       assert 1.1400265776690206 < 0.1
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.68, NixOS, 27.05 (Axolotl), 27.05.20261213.39b5f66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`

### Notify maintainers

@pbsds

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607331
