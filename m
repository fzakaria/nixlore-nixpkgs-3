From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: add riscv64-linux support
Date: Tue, 15 Dec 2026 14:13:46 +0000
Message-ID: <560645.rc4930779331@nixpkgs.nixlore.dev>
In-Reply-To: <560645.rc4195758064@nixpkgs.nixlore.dev>
References: <560645@nixpkgs.nixlore.dev> <560645.rc4195758064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560645#discussion_r4930779331
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
> @@ -138,6 +138,10 @@ buildPythonPackage (finalAttrs: {
>      # RuntimeWarning: divide by zero encountered in det
>      "test_array_notimpl_function_dask"
>    ]
> +  ++ lib.optionals stdenv.hostPlatform.isRiscV64 [
> +    # RuntimeWarning: invalid value encountered in floor
> +    "test_pandas_timestamp_overflow_pyarrow"
> +  ]

Any news on this?
