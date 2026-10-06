From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ceph: add riscv64-linux support
Date: Tue, 06 Oct 2026 13:20:03 +0000
Message-ID: <560645.rc4195758064@nixpkgs.nixlore.dev>
In-Reply-To: <560645.patch.e2a040abed1b@nixpkgs.nixlore.dev>
References: <560645@nixpkgs.nixlore.dev> <560645.patch.e2a040abed1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560645#discussion_r4195758064
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006132003.trM4brdmISFukf6taNfeMWisRqZftT8yQHiW8Wxy_o0@z>

> diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
> @@ -138,6 +138,10 @@ buildPythonPackage (finalAttrs: {
>      # RuntimeWarning: divide by zero encountered in det
>      "test_array_notimpl_function_dask"
>    ]
> +  ++ lib.optionals stdenv.hostPlatform.isRiscV64 [
> +    # RuntimeWarning: invalid value encountered in floor
> +    "test_pandas_timestamp_overflow_pyarrow"
> +  ]

This feels like a legitimate bug that should at least be filed with a related project.
Without a stacktrace I wouldn't really know where to ever look.
I did find [a *numpy* issue with RISC-V failures in *floor*](https://redirect.github.com/numpy/numpy/issues/32376), but that's probably unrelated.

This is not technically a blocker, but it would be nice to at least know that a bug was reported somewhere (or whether someone can reproduce the failure).
