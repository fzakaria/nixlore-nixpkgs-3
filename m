From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add BAP to nixpkgs
Date: Sun, 09 Apr 2017 07:26:42 +0000
Message-ID: <24586.c292769516@nixpkgs.nixlore.dev>
In-Reply-To: <24586@nixpkgs.nixlore.dev>
References: <24586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24586#issuecomment-292769516
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vgbl `ocurl` tries to put `libcurl`'s linker flags into its output object files, since ocaml does all the linking at the end. I don't have a mac to test with, but I believe that `pkg-config` on a mac  for `libcurl` may output `-lssh`, but `-lssh` isn't a propagated dependency. We could probably work around this by just having `ocurl` explicitly propagate libcurl's ssh dependency, but that seems kind of ad-hoc.

You're correct that `ppx_jane` should have been an input to `bap`, but since it's a ppx module, it actually needs to be in propagated build inputs, since anything linking against bap may use `ppx_bap`, which will in turn invoke `ppx_jane` (I'm not aware of any way to bake the path into it, see also how `ppx_jane` itself uses propagation for all the ppxes it bundles). I suspect that what happend for you was:

* Something that declared `ppx_jane` as a propagated input for 4.02 build does not in a 4.03+ build
* BAP didn't declare `ppx_jane` as a propagated input, so it went missing for 4.03+
* When you added it to regular inputs, it removed it from propagated even in the 4.02 case, causing the same failure

I've tried adding it to propagated build inputs locally, and it builds+passes tests on 4.02 on my [hydra](https://hydra.maurer.codes/eval/7), but 4.03 still fails to build, complaining about `ppx_bench` being missing:

```
+ ocamlfind ocamldep -package bap-plugin-abi -package ppx_jane -package core_kernel -package bap -modules abi.ml > abi.ml.depends
sh: /nix/store/zy3mmapa7q6xvxyqzlbwcx8jnskbj8j3-ocaml4.03.0-ppx_bench-113.33.00+4.03/lib/ocaml/4.03.0/site-lib/ppx_bench/./ppx: No such file or directory
```

Checking this package vs the 4.02 one,

```
[maurer@durandal:~/Development/nixpkgs-bap]$ ls /nix/store/zy3mmapa7q6xvxyqzlbwcx8jnskbj8j3-ocaml4.03.0-ppx_bench-113.33.00+4.03/lib/ocaml/4.03.0/site-lib/ppx_bench/
benchmark_accumulator.annot  ppx_bench.a      ppx_bench.cmt   ppx_bench.cmxs     ppx_bench_lib.cmt
benchmark_accumulator.cmt    ppx_bench.annot  ppx_bench.cmti  ppx_bench_lib.a    ppx_bench_lib.cmx
benchmark_accumulator.cmti   ppx_bench.cma    ppx_bench.cmx   ppx_bench_lib.cma  ppx_bench_lib.cmxa
META                         ppx_bench.cmi    ppx_bench.cmxa  ppx_bench_lib.cmi  ppx_bench_lib.cmxs

[maurer@durandal:~/Development/nixpkgs-bap]$ ls /nix/store/wkd5mzb45biz6pq4v946jsb3bmpw1c8j-ocaml-ppx_bench-113.33.03/lib/ocaml/4.02.3/site-lib/ppx_bench/
benchmark_accumulator.annot  META         ppx_bench.annot  ppx_bench.cmt   ppx_bench.cmxa   ppx_bench_lib.cma  ppx_bench_lib.cmx
benchmark_accumulator.cmt    ppx          ppx_bench.cma    ppx_bench.cmti  ppx_bench.cmxs   ppx_bench_lib.cmi  ppx_bench_lib.cmxa
benchmark_accumulator.cmti   ppx_bench.a  ppx_bench.cmi    ppx_bench.cmx   ppx_bench_lib.a  ppx_bench_lib.cmt  ppx_bench_lib.cmxs

[maurer@durandal:~/Development/nixpkgs-bap]$ 
```

which makes it look like the version of `ppx_bench` we build on 4.03 has an issue.
