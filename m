From: "titanous" <titanous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 3.2 -> 3.3
Date: Wed, 19 Feb 2020 09:54:34 +0000
Message-ID: <80405.rc381185220@nixpkgs.nixlore.dev>
In-Reply-To: <80405.rc381144793@nixpkgs.nixlore.dev>
References: <80405@nixpkgs.nixlore.dev> <80405.rc381144793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80405#discussion_r381185220
X-GitHub-Login: titanous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
> @@ -1,7 +1,7 @@
>  { stdenv, fetchurl, fetchpatch, cmake, nasm, numactl
>  , numaSupport ? stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isx86 || stdenv.hostPlatform.isAarch64)  # Enabled by default on NUMA platforms
>  , debugSupport ? false # Run-time sanity checks (debugging)
> -, highbitdepthSupport ? false # false=8bits per channel, true=10/12bits per channel
> +, highbitdepthSupport ? true # false=8bits per channel, true=10/12bits per channel

10-bit video is widely available, and I don't see the downside of enabling this by default? Without this as the default it's pretty annoying to get an ffmpeg that can transcode HDR stuff.
