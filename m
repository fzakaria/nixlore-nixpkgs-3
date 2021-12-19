From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwrapped GCC is propagated to user environments
Date: Sun, 19 Dec 2021 21:41:12 +0000
Message-ID: <21751.c997466038@nixpkgs.nixlore.dev>
In-Reply-To: <21751@nixpkgs.nixlore.dev>
References: <21751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21751#issuecomment-997466038
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's `PATH` for the build in question (this is for the `singular` derivation) as seen in `config.log`. Note that the wrapped `gcc` appears just before the unwrapped `gcc`. The original comment in this issue says "[b]ecause unwrapped GCC is propagated to user environments from the wrapper", and I took it at face value. I will check if this is `singular`-specific, though.

```
PATH: /nix/store/mk6jf2n2bysmgvyl3g3krx1ml8r2b74z-bison-3.8.2/bin/
PATH: /nix/store/32n29c24bipfj2igyk8nbkvl8fpkfnm3-gnum4-1.4.19/bin/
PATH: /nix/store/8sfnian5c4kxrn7375cpcd5vq42gzfhy-perl-5.34.0/bin/
PATH: /nix/store/wsh0gbw514d4d996ynfgnjm82ki0fq1m-pkg-config-wrapper-0.29.2/bin/
PATH: /nix/store/l6f1d3jwcpnd6y7arxipxlcn9w8kxaqz-autoconf-2.71/bin/
PATH: /nix/store/k3hsxr3j3k8zmb04mdmm3hjbflawb73a-automake-1.16.3/bin/
PATH: /nix/store/zvvajyh85j0rbwkzfq5xddap762r4qy6-gettext-0.21/bin/
PATH: /nix/store/fbkyvpjnxhh7kkgv3jy9r88lj3xhf7y2-libtool-2.4.6/bin/
PATH: /nix/store/rhcg1qsv8p05cqd7am2az69hmi2i79sh-sharutils-4.15.2/bin/
PATH: /nix/store/hg41y6yp6rzl5z0fikn11hp9xva6dgll-doxygen-1.8.20/bin/
PATH: /nix/store/5801xhsdi62mir8012ma8si0ms3f9bl5-graphviz-2.49.3/bin/
PATH: /nix/store/lgqzk1naj9gq72zb164ggm5m158bmywl-texinfo-4.13a/bin/
PATH: /nix/store/m2qvdhzhfj7wdglyicaq1s8zr3biq3z7-texlive-combined-small-2021.20210408/bin/
PATH: /nix/store/18biibvrl9dg65ixz322x1wlccmgvkrl-patchelf-0.13/bin/
PATH: /nix/store/lmjarab5jydvmfng8zcqp40bcq0141z3-gcc-wrapper-9.3.0/bin/
PATH: /nix/store/919j2hfysp5iwvd2ssqkaj5n519pkaik-gcc-9.3.0/bin/
PATH: /nix/store/1d3vmlyd1c26gbdfjf14ykmm9qdmm094-glibc-2.33-56-bin/bin/
PATH: /nix/store/00b76mg3gjj4k394psj85gxmb047w69h-coreutils-9.0/bin/
PATH: /nix/store/r7izxhclvhvsjagssq0mnwwfrymlgzmg-binutils-wrapper-2.35.2/bin/
PATH: /nix/store/5rs0jfwgffx4cizpsn7ffhhisl22bxh0-binutils-2.35.2/bin/
PATH: /nix/store/x4kj84z42zm9r55h37qrny7b561h7wd1-ncurses-6.2-dev/bin/
PATH: /nix/store/8dcsbcip7n6s0lka6qjab1r2xvzwvh82-ncurses-6.2/bin/
PATH: /nix/store/hk73bm8ghyd0a4dr19fqc49k2i0l14qn-readline-6.3p08/bin/
PATH: /nix/store/vfn4gl8ss50cxp1g48345v7sibx4pjms-lrcalc-1.2/bin/
PATH: /nix/store/a05p4npf1i14qvsg61w13qhy5iwz7xhx-gfan-0.6.2/bin/
PATH: /nix/store/m3j7jccj9jja8wm0b5wlipwk8si9dzh7-cddlib-0.94m/bin/
PATH: /nix/store/00b76mg3gjj4k394psj85gxmb047w69h-coreutils-9.0/bin/
PATH: /nix/store/7pwbf3i7sbr839sjrpp3slj2xs3cqzag-findutils-4.8.0/bin/
PATH: /nix/store/cpinvxbv2w0w8sl3xnfikkjnvr71s993-diffutils-3.8/bin/
PATH: /nix/store/mfkb1fqhr43zhn251ynf7zmx52h0mg6d-gnused-4.8/bin/
PATH: /nix/store/inysrik3db3a125vb1ivwg5f9lprb9pi-gnugrep-3.7/bin/
PATH: /nix/store/0ixdpwkdn2rsx7algazgkgvm5gkj7nd8-gawk-5.1.1/bin/
PATH: /nix/store/pz324z68c586mm9kp22pcdxxar9igxqx-gnutar-1.34/bin/
PATH: /nix/store/dp647s0x345iczbwrlcqjmyabcpxq7hv-gzip-1.11/bin/
PATH: /nix/store/y7nh0cjqdz7qydanzinpavqal4jb8in4-bzip2-1.0.6.0.2-bin/bin/
PATH: /nix/store/7a65i3akpsiwjq9xb8rr26m1rkx4g4wj-gnumake-4.3/bin/
PATH: /nix/store/9b7h9qbf4c7c236f53nmrz3x0g9cfj0p-bash-5.1-p12/bin/
PATH: /nix/store/9jnf0kjfgnyinagi44jh52vn7x2ipdhn-patch-2.7.6/bin/
PATH: /nix/store/z8hqh6bayrx3d6id0frrcwjva7261gpm-xz-5.2.5-bin/bin/
PATH: /home/collares/.nix-profile/bin/
```
