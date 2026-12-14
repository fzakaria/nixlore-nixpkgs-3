From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: 1.13.8 -> 2.0.4
Date: Mon, 14 Dec 2026 08:13:30 +0000
Message-ID: <594460.rc4909951808@nixpkgs.nixlore.dev>
In-Reply-To: <594460.rc4900773699@nixpkgs.nixlore.dev>
References: <594460@nixpkgs.nixlore.dev> <594460.rc4900773699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594460#discussion_r4909951808
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
> @@ -30,59 +30,59 @@ let
> [...]
> -        hash = "sha256-3bolvTXpxsdbxwbBJgAbjOjghNQO83BQ5qppY+g264s=";
> +        url = "https://github.com/k2-fsa/kaldi-decoder/archive/refs/tags/v0.6.5.tar.gz";
> +        hash = "sha256-Bf9LA1Drbhj2cNDHiQOzxdq0NuQyHf/ZDvFPJuptfIU=";
>        };
>      }
>      {
> -      name = "piper-phonemize-f3ff95afc03640bc1399e113e83361192a2fafb4.zip";
> +      name = "utf8proc-2.12.0.tar.gz";

Done in 2605b86. `utf8proc` is now a package input, its source is passed through `FETCHCONTENT_SOURCE_DIR_UTF8PROC`, and the extra `fetchurl` entry is gone. nixpkgs' utf8proc is 2.12.0, the same version upstream pins. On the fork branch the cache list is generated, and the generator skips every dependency named by a `FETCHCONTENT_SOURCE_DIR_*` flag, so a future update will not re-add the tarball. nixpkgs-review is green on 2605b86.

Prepared with Codex CLI 0.174.0 (model auto/deepseek-v4.1-flash); reviewed before submission.
