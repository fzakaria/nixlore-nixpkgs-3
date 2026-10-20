From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ceph: add riscv64-linux support
Date: Tue, 20 Oct 2026 07:49:14 +0000
Message-ID: <560645.rc4322644794@nixpkgs.nixlore.dev>
In-Reply-To: <560645.rc4195758064@nixpkgs.nixlore.dev>
References: <560645@nixpkgs.nixlore.dev> <560645.rc4195758064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560645#discussion_r4322644794
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261020074914.fY-O9UtVwmpjApnzafdPWNXf6CDw9jPZFd-LE91DEgw@z>

> diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
> @@ -138,6 +138,10 @@ buildPythonPackage (finalAttrs: {
>      # RuntimeWarning: divide by zero encountered in det
>      "test_array_notimpl_function_dask"
>    ]
> +  ++ lib.optionals stdenv.hostPlatform.isRiscV64 [
> +    # RuntimeWarning: invalid value encountered in floor
> +    "test_pandas_timestamp_overflow_pyarrow"
> +  ]

Hi,

I will reproduce the issue.

Best Regards
