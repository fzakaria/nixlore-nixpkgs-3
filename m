From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchcargo: use flat tar.gz file for vendored src instead of recursive hash dir
Date: Sun, 02 Feb 2020 22:32:46 +0000
Message-ID: <78501.rc373881040@nixpkgs.nixlore.dev>
In-Reply-To: <78501.rc373876390@nixpkgs.nixlore.dev>
References: <78501@nixpkgs.nixlore.dev> <78501.rc373876390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78501#discussion_r373881040
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetchCargoTarball.nix b/pkgs/build-support/rust/fetchCargoTarball.nix
> @@ -0,0 +1,81 @@
> [...]
> +    install -D $CARGO_CONFIG $name/.cargo/config;
> +  '';
> +
> +  # Build a reproducible tar, per instructions at https://reproducible-builds.org/docs/archives/
> +  installPhase = ''
> +    tar --owner=0 --group=0 --numeric-owner --format=gnu \
> +        --sort=name --mtime="@$SOURCE_DATE_EPOCH" \
> +        -czvf $out $name

Removed.  

BTW, here's a concrete example of the difference that this makes to the `attr.cargoDeps` size:

```
156M /nix/store/vdaa161ixsyjmvqpyf101nvkrf9w0ddm-ripgrep-11.0.2-vendor
16M  /nix/store/cwafl8f9gradpyhs4mjygnkl8mijq558-ripgrep-11.0.2-vendor.tar.gz
```
`156M` -> `16M` is a pretty big difference when you add up across all the Rust packages!

We could get down all the way to `11M` if we're willing to spend ~5x as much time compressing [1].

[1] Evidence for this claim:
```
$ out=/nix/store/vdaa161ixsyjmvqpyf101nvkrf9w0ddm-ripgrep-11.0.2-vendor
$ hyperfine --prepare 'rm ripgrep*' "tar -cjf ripgrep.bz2 $out" "tar -czf ripgrep.tar.gz $out"
Benchmark #1: tar -cjf ripgrep.bz2 /nix/store/vdaa161ixsyjmvqpyf101nvkrf9w0ddm-ripgrep-11.0.2-vendor
  Time (mean ± σ):     14.849 s ±  0.476 s    [User: 14.739 s, System: 0.196 s]
  Range (min … max):   13.668 s … 15.423 s    10 runs

Benchmark #2: tar -czf ripgrep.tar.gz /nix/store/vdaa161ixsyjmvqpyf101nvkrf9w0ddm-ripgrep-11.0.2-vendor
  Time (mean ± σ):      2.610 s ±  0.037 s    [User: 2.644 s, System: 0.199 s]
  Range (min … max):    2.570 s …  2.694 s    10 runs

Summary
  'tar -czf ripgrep.tar.gz /nix/store/vdaa161ixsyjmvqpyf101nvkrf9w0ddm-ripgrep-11.0.2-vendor' ran
    5.69 ± 0.20 times faster than 'tar -cjf ripgrep.bz2 /nix/store/vdaa161ixsyjmvqpyf101nvkrf9w0ddm-ripgrep-11.0.2-vendor'
```
