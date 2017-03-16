From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inspectrum: 20160403 -> 20170218
Date: Thu, 16 Mar 2017 23:37:27 +0000
Message-ID: <23903.rc106556472@nixpkgs.nixlore.dev>
In-Reply-To: <23903.rc106498916@nixpkgs.nixlore.dev>
References: <23903@nixpkgs.nixlore.dev> <23903.rc106498916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23903#discussion_r106556472
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liquid-dsp/default.nix b/pkgs/development/libraries/liquid-dsp/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "liquid-dsp-${version}";
> +  version = "20170307";
> +
> +  src = fetchFromGitHub {
> +    owner = "jgaeddert";
> +    repo = "liquid-dsp";
> +    rev = "8c1978fa4f5662b8849fe712be716958f29cec0e";

v1.3.0 fails to compile:

```
/nix/store/ndqahbwrnabiaszk0s8cblhgwhid5kn0-gcc-5.4.0/lib/gcc/x86_64-unknown-linux-gnu/5.4.0/include/pmmintrin.h:50:1: error: inlining failed in call to always_inline '_mm_addsub_ps': target specific option mismatch
 _mm_addsub_ps (__m128 __X, __m128 __Y)
 ^
src/dotprod/src/dotprod_cccf.mmx.c:255:11: error: called from here
         s = _mm_addsub_ps( ci, cq );
           ^
In file included from src/dotprod/src/dotprod_cccf.mmx.c:49:0:
```

This seems to be fixed in the version I referenced.
