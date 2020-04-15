From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] C++ compilers: Be sane with standard libraries
Date: Wed, 15 Apr 2020 08:32:02 +0000
Message-ID: <85189.rc408671673@nixpkgs.nixlore.dev>
In-Reply-To: <85189.rc408417741@nixpkgs.nixlore.dev>
References: <85189@nixpkgs.nixlore.dev> <85189.rc408417741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85189#discussion_r408671673
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -127,11 +125,16 @@ if [ "$NIX_@infixSalt@_ENFORCE_NO_NATIVE" = 1 ]; then
> [...]
> +fi
> +NIX_@infixSalt@_CFLAGS_LINK="$NIX_@infixSalt@_CSTDLIB_LINK  $NIX_@infixSalt@_CFLAGS_LINK"
> +
>  if [[ "$isCpp" = 1 ]]; then
> -    if [[ "$cppInclude" = 1 ]]; then
> -        NIX_@infixSalt@_CFLAGS_COMPILE+=" ${NIX_@infixSalt@_CXXSTDLIB_COMPILE:-@default_cxx_stdlib_compile@}"
> +    if [[ "$stdInclude" = 1 ]]; then
> +        NIX_@infixSalt@_CFLAGS_COMPILE="$NIX_@infixSalt@_CXXSTDLIB_COMPILE $NIX_@infixSalt@_CFLAGS_COMPILE"

```console
$ hyperfine "bash -c 'a=0; for i in \$(seq 1 100000); do a+=0; done'" "bash -c 'a=0; for i in \$(seq 1 100000); do a=\"0$a\"; done'"
Benchmark #1: bash -c 'a=0; for i in $(seq 1 100000); do a+=0; done'
  Time (mean ± σ):     983.5 ms ±   8.9 ms    [User: 494.8 ms, System: 491.3 ms]
  Range (min … max):   973.2 ms … 999.2 ms    10 runs

Benchmark #2: bash -c 'a=0; for i in $(seq 1 100000); do a="0"; done'
  Time (mean ± σ):     130.6 ms ±   2.3 ms    [User: 123.1 ms, System: 10.3 ms]
  Range (min … max):   127.3 ms … 135.8 ms    22 runs

Summary
  'bash -c 'a=0; for i in $(seq 1 100000); do a="0"; done'' ran
    7.53 ± 0.15 times faster than 'bash -c 'a=0; for i in $(seq 1 100000); do a+=0; done''
hyperfine "bash -c 'a=0; for i in \$(seq 1 100000); do a+=0; done'"   7.96s user 5.32s system 100% cpu 13.208 total
```
