From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] BLAS/LAPACK fixup and expand docs
Date: Wed, 22 Apr 2020 22:07:29 +0000
Message-ID: <85799.rc413365873@nixpkgs.nixlore.dev>
In-Reply-To: <85799.patch.480a55a6b695@nixpkgs.nixlore.dev>
References: <85799@nixpkgs.nixlore.dev> <85799.patch.480a55a6b695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85799#discussion_r413365873
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/overlays.xml b/doc/using/overlays.xml
> @@ -208,9 +216,12 @@ self: super:
> [...]
>         interfaces. Note that the same can be accomplished at runtime
> -       using <literal>LD_PRELOAD</literal> of libblas.so.3 and
> -       liblapack.so.3.
> +       using <literal>LD_LIBRARY_PATH</literal> of libblas.so.3 and
> +       liblapack.so.3. For instance:
>       </para>
> +     <programlisting>
> +$ LD_LIBRARY_PATH=$(nix-build -A mkl):$LD_LIBRARY_PATH nix-shell -p octave --run octave

```suggestion
$ LD_LIBRARY_PATH=$(nix-build -A mkl)/lib:$LD_LIBRARY_PATH nix-shell -p octave --run octave
```
Need the `lib` subdir here.

```console
$ tree -d $(nix-build -A mkl)
/nix/store/pcb5wkcxql1vnf0r4mfp45r36wc8r9kc-mkl-2020.1.217
├── include
│   └── fftw
└── lib
    └── pkgconfig

4 directories
