From: "zot" <zot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using dockerTools for Julia 1.1 includes gfortran in image
Date: Mon, 03 Jun 2019 15:00:16 +0000
Message-ID: <62588.c498293756@nixpkgs.nixlore.dev>
In-Reply-To: <62588@nixpkgs.nixlore.dev>
References: <62588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62588#issuecomment-498293756
X-GitHub-Login: zot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for telling me about that command! However...

`nix-store -qR /nix/store/*julia*1.1.0|sort -t- -k2` gives me
```sh
/nix/store/sh18yp1h3svmc0h9rqki81xs7srh5wky-arpack-3.7.0
/nix/store/x0mlaj4z4ciycaycfwc36l1932mwywfj-bash-4.4-p23
/nix/store/5pjazw71xk4kysxrzacgjl4iai691k25-curl-7.64.1
/nix/store/i7vm41ch8xwvycrvggqjxsf0wd7rn66x-fftw-double-3.3.8
/nix/store/az05csp0rq3fzsf4cdvisfzrk1gvj9mh-fftw-single-3.3.8
/nix/store/jhah1057vq9d6j6jqzq0yhhlc6fybdj6-gcc-7.4.0-lib
/nix/store/fq7visn08my9ljy8qjyqiwjc8inip28b-gfortran-7.4.0
/nix/store/zpws4v8bs5xfad08yyvx3a7y6fynwcdz-gfortran-7.4.0-lib
/nix/store/c745s6cnnxy6c98bvhi0qsijrh3ikag1-glibc-2.27
/nix/store/glx4vsd291jvbjzg49knldfq2mlhrpzn-glibc-2.27-bin
/nix/store/yi01h84z709wf02id8hsb170z53wvk7r-glibc-2.27-dev
/nix/store/m6hisb1d7q1c4z0s3icax40gynz4f8fl-gmp-6.1.2
/nix/store/s9fsc6ybfw0ild6krcy9vyy63aw98sgw-http-parser-2.9.2
/nix/store/axhf54kwpqx092dgdijpkdiacpg6m6d8-isl-0.17.1
/nix/store/47c09bghhvxv47ww87gr6pfxzzwmaj29-julia-1.1.0
/nix/store/93rldbdly90q16lzk7hzilhk4qkdpqfq-keyutils-1.6-lib
/nix/store/2mp9vj02pvw1l2qvbfn8pd3g4brrr9vh-libgit2-0.26.6
/nix/store/hpmni5y805q7a07q9sn3nwjk4i2m2jl5-libkrb5-1.17
/nix/store/fgvj46pwyixlnbypdbw23fzpwljzd0x3-libmpc-1.1.0
/nix/store/irqcza91k5smn6f4dyvqzw0zjn50d58f-libssh2-1.8.2
/nix/store/n7nnwrwzl3ad7031dh44m1c0jhaah8kk-libunwind-1.3.1
/nix/store/8ggq985vcms0n68nam8yqa75m27mizlv-libunwind-1.3.1-dev
/nix/store/c7jkmfjhl3jkgnkrhh021vrqry7zplc1-linux-headers-4.19.16
/nix/store/8ljb9a2qwbc9b8jx7qgjm2h85vdzkb22-mpfr-4.0.2
/nix/store/kmscm0qm9j480wpd1yh42b1g0zc6qbmv-nghttp2-1.38.0-lib
/nix/store/dbi74n4ilyq0n3vgsgx9n32233sxqg50-openblas-0.3.6
/nix/store/8ixamygjpn5yjh8ylc26r04zv2qfnvhl-openlibm-0.6.0
/nix/store/24rjf1bpnp4xmhcb3rn7yw104ar0z1wl-openspecfun-0.5.3
/nix/store/sm4yylq92rip64wdk3iniy91w48a90ia-openssl-1.0.2r
/nix/store/r6mrgd9k1jzzqrhphrg1qgxvgvbka7p8-pcre2-10.33
/nix/store/151gpixhds1jph8yl38pjadarzncrqc9-utf8proc-2.4.0
/nix/store/hfgblg8bdj328pbp9lmmf1wn58gq4b4s-xz-5.2.4
/nix/store/p7ahk6h800bs4q6mfhhhbiwrc2zn5lqh-xz-5.2.4-bin
/nix/store/70jiwcw0xfbzflaiycrk7ryi22lw3rp8-xz-5.2.4-dev
/nix/store/ynykygggqw7l6wy5cp45565c0phxh8kv-zlib-1.2.11
```
but `nix why-depends nixpkgs.julia_11 nixpkgs.gfortran` gives me
```sh
'nixpkgs.julia_11' does not depend on 'nixpkgs.gfortran'
```
