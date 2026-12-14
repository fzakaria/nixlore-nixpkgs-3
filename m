From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: 1.13.8 -> 2.0.4
Date: Mon, 14 Dec 2026 08:13:24 +0000
Message-ID: <594460.rc4909950995@nixpkgs.nixlore.dev>
In-Reply-To: <594460.rc4900761424@nixpkgs.nixlore.dev>
References: <594460@nixpkgs.nixlore.dev> <594460.rc4900761424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594460#discussion_r4909950995
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
> @@ -30,59 +30,59 @@ let
> [...]
> -        hash = "sha256-kXbMZvx84e34XPNVsG4yDFfbYpffdCd/V1GDRoiTz2E=";
> +        url = "https://github.com/csukuangfj/kaldi-hmm-gmm/archive/refs/tags/v1.4.0.tar.gz";
> +        hash = "sha256-i/Di4T/p8qjSSsbMjsdLq6Ln2X2+ddprJzOwczsC1Zs=";
>        };
>      }
>      {
> -      name = "simple-sentencepiece-0.7.tar.gz";
> +      name = "kaldi_native_io-1.23.2.tar.gz";

Done in 2605b86. `python3Packages.python` now sits in `nativeBuildInputs` unconditionally, so the `PYTHON_EXECUTABLE` fallback in `kaldi_native_io` finds an interpreter even with `pythonSupport = false`. I checked that `sherpa-onnx.override { pythonSupport = false; }` evaluates with import-from-derivation disabled; the default build and the Python variants are covered by nixpkgs-review on the current head.

Prepared with Codex CLI 0.174.0 (model auto/deepseek-v4.1-flash); reviewed before submission.
