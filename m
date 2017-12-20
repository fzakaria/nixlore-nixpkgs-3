From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: Different versions of text from transitive package from Turtle vs direct use
Date: Wed, 20 Dec 2017 00:27:09 +0000
Message-ID: <32837.c352928106@nixpkgs.nixlore.dev>
In-Reply-To: <32837@nixpkgs.nixlore.dev>
References: <32837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32837#issuecomment-352928106
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're both on `x86_64-linux` and we're fixing nixpkgs so there's only a couple of other places that differences should be coming in. Our config.nix is probably different, but mine is mostly empty.

I get the following derivation when instantiating:
```
$ nix-instantiate -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/1d7f90cba209511ff156914e9c3ee4d638aeeabd.tar.gz -E 'with import <nixpkgs> { }; ghc.withPackages (p: with p; [ text turtle ])'
/nix/store/qbi9xkjbf5qxrvq3xjdx3nzwx6mq1y7j-ghc-8.0.2-with-packages.drv
```
```
Derive(
  [("out", "/nix/store/7axh7ilfypgpcbr6z7cn1pxmc2i0kzdh-ghc-8.0.2-with-packages", "", "")]
, [ ("/nix/store/19bhvzw3zg187sa7sid3l2ir5q2bhzxm-optional-args-1.0.1.drv", ["out"])
  , ("/nix/store/1bx5597l7vlydibvk0957sncsqh2zasm-optparse-applicative-0.13.2.0.drv", ["out"])
  , ("/nix/store/21q04ys42zm81y17x0kv18r8q8myijw9-lndir-1.0.3.drv", ["out"])
  , ("/nix/store/224k75bq5sagnvhdljf8nkz6lhmhsgk6-hashable-1.2.6.1.drv", ["out"])
  , ("/nix/store/31pyhk751rahdcj55svyrmwrkqg3fbzw-hostname-1.0.drv", ["out"])
  , ("/nix/store/4qrg9xvxds0k9pgsvjgzxppsb77cdm3r-StateVar-1.1.0.4.drv", ["out"])
  , ("/nix/store/5kc5rqf5ypg9icsj5kbiv8qjvp6znvmk-turtle-1.3.6.drv", ["out"])
  , ("/nix/store/6ikch60z6kaj1xwj0ssgrs3vs745mxbz-ansi-wl-pprint-0.6.7.3.drv", ["out"])
  , ("/nix/store/6j93wc4h8icp88v6gawfqwij6ch64wii-system-fileio-0.3.16.3.drv", ["out"])
  , ("/nix/store/a8s4965q6inj8dm52cjvfvr9m59afkxl-vector-0.12.0.1.drv", ["out"])
  , ("/nix/store/b5krdk6z42ml3wjnmmmc6zn2ga15r22n-contravariant-1.4.drv", ["out"])
  , ("/nix/store/bhnkgais4lf47z1s7jhdf7bhz688mib0-vector-th-unbox-0.2.1.6.drv", ["out"])
  , ("/nix/store/dycqhwx5kyg62xa7m1przlmp6q2c6cjl-base-orphans-0.6.drv", ["out"])
  , ("/nix/store/f12fbfmanmaj6a3ghdav4vliczprd98r-exceptions-0.8.3.drv", ["out"])
  , ("/nix/store/fqlw5w0m3aq8r7542d78z2wzh25qsaix-text-1.2.2.2.drv", ["out"])
  , ("/nix/store/g4dcqc5cf0klswm7683w3cb57znykc6g-distributive-0.5.3.drv", ["out"])
  , ("/nix/store/hvsg8z6c3aiikvxc8q7gsichp5i1gdzq-hook.drv", ["out"])
  , ("/nix/store/i5yvqw8a307ih3202iaz56p0ljy76pzm-stm-2.4.4.1.drv", ["out"])
  , ("/nix/store/il75h65nysd74xl25i49k1k8x6r19sx6-stdenv.drv", ["out"])
  , ("/nix/store/k2xqij2cmj8jjfn3zsxma5yq8y7b6jh5-primitive-0.6.2.0.drv", ["out"])
  , ("/nix/store/k4dbbmkc71fmxlx78gyhg2bdwvp1mw1h-comonad-5.0.2.drv", ["out"])
  , ("/nix/store/k7ad2h5gds9ss36x18qbj8vlgqip6sxq-ansi-terminal-0.6.3.1.drv", ["out"])
  , ("/nix/store/kljhrihk7kh8dglqsy84705dl7ic9ik0-clock-0.7.2.drv", ["out"])
  , ("/nix/store/q016sdwhlpjq5srpwqqaics90fy1fs1i-transformers-compat-0.5.1.4.drv", ["out"])
  , ("/nix/store/qiq6fr3mqjvcpk423pxzfpnk1cvyg3pm-profunctors-5.2.1.drv", ["out"])
  , ("/nix/store/qqm9rzwkzyxpmilmicknvzj6jxkd6d2w-bash-4.4-p12.drv", ["out"])
  , ("/nix/store/r6y46vn2cz7wphyr21mp177jmj9pxw50-math-functions-0.2.1.0.drv", ["out"])
  , ("/nix/store/rb85kf2l1l5jc3b942q91y3h1m5440bh-ghc-8.0.2.drv", ["out"])
  , ("/nix/store/rfl2df20zlbx7av29qxj8ji7m74hphly-bifunctors-5.4.2.drv", ["out"])
  , ("/nix/store/rga047w3ssvkncz8jwa8vysn5nwazg2d-system-filepath-0.4.13.4.drv", ["out"])
  , ("/nix/store/rzvnci15f3pjibhwv8k4pmhlhmpp07zk-semigroups-0.18.3.drv", ["out"])
  , ("/nix/store/s541zmn6k3izn6828640a2hy838firlg-managed-1.0.5.drv", ["out"])
  , ("/nix/store/sk9xiabdhd720q9lhnj82rqih60y0xds-unix-compat-0.4.3.1.drv", ["out"])
  , ("/nix/store/swl24s75jwqdvraz36784h3dwlgpswp4-async-2.1.1.1.drv", ["out"])
  , ("/nix/store/v22xnwygl5bbv53hchzzxzlglqkh2zmh-void-0.7.2.drv", ["out"])
  , ("/nix/store/vbf7pjn46dbxmlb0syi701ayma4h2wsm-mwc-random-0.13.6.0.drv", ["out"])
  , ("/nix/store/w96xshgy1qxa7bjx2cyhc976bnpihw0v-unordered-containers-0.2.8.0.drv", ["out"])
  , ("/nix/store/wn8qgriy47z11893wp2bsf66678fba2m-tagged-0.8.5.drv", ["out"])
  , ("/nix/store/xl281c4svnaxhbj80fiwjrljlfq3z0qv-foldl-1.2.5.drv", ["out"])
  , ("/nix/store/xxc3flq56i2yra69fh8g4wm8nqzk1k64-temporary-1.2.1.1.drv", ["out"])
  , ("/nix/store/z3ql63zn3lbxsmpsgf3p5xlriw33z9ii-mtl-2.2.1.drv", ["out"])
  ]
, ["/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh"]
, "x86_64-linux"
, "/nix/store/65l6hr8snf4v823f974k97jc65i7bhvf-bash-4.4-p12/bin/bash"
, ["-e", "/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh"]
, [ ("allowSubstitutes", "")
  , ("buildCommand", "mkdir -p $out\nfor i in $paths; do\n  /nix/store/5mw5wjjp20j3yhdg47fcrwigy2mykchp-lndir-1.0.3/bin/lndir -silent $i $out\ndone\n. /nix/store/vjz37j6j41c8yrbd6mvm85aq07dw83z9-hook/nix-support/setup-hook\n\n# wrap compiler executables with correct env variables\n\nfor prg in ghc ghci ghc-8.0.2 ghci-8.0.2; do\n  if [[ -x \"/nix/store/vsiqpgar1g1vigqkr69sf7gvqig2m6zv-ghc-8.0.2/bin/$prg\" ]]; then\n    rm -f $out/bin/$prg\n    makeWrapper /nix/store/vsiqpgar1g1vigqkr69sf7gvqig2m6zv-ghc-8.0.2/bin/$prg $out/bin/$prg                           \\\n      --add-flags '\"-B$NIX_GHC_LIBDIR\"'                   \\\n      --set \"NIX_GHC\"        \"$out/bin/ghc\"     \\\n      --set \"NIX_GHCPKG\"     \"$out/bin/ghc-pkg\" \\\n      --set \"NIX_GHC_DOCDIR\" \"$out/share/doc/ghc/html\"                  \\\n      --set \"NIX_GHC_LIBDIR\" \"$out/lib/ghc-8.0.2\"                  \\\n       \\\n      \n  fi\ndone\n\nfor prg in runghc runhaskell; do\n  if [[ -x \"/nix/store/vsiqpgar1g1vigqkr69sf7gvqig2m6zv-ghc-8.0.2/bin/$prg\" ]]; then\n    rm -f $out/bin/$prg\n    makeWrapper /nix/store/vsiqpgar1g1vigqkr69sf7gvqig2m6zv-ghc-8.0.2/bin/$prg $out/bin/$prg                           \\\n      --add-flags \"-f $out/bin/ghc\"                           \\\n      --set \"NIX_GHC\"        \"$out/bin/ghc\"     \\\n      --set \"NIX_GHCPKG\"     \"$out/bin/ghc-pkg\" \\\n      --set \"NIX_GHC_DOCDIR\" \"$out/share/doc/ghc/html\"                  \\\n      --set \"NIX_GHC_LIBDIR\" \"$out/lib/ghc-8.0.2\"\n  fi\ndone\n\nfor prg in ghc-pkg ghc-pkg-8.0.2; do\n  if [[ -x \"/nix/store/vsiqpgar1g1vigqkr69sf7gvqig2m6zv-ghc-8.0.2/bin/$prg\" ]]; then\n    rm -f $out/bin/$prg\n    makeWrapper /nix/store/vsiqpgar1g1vigqkr69sf7gvqig2m6zv-ghc-8.0.2/bin/$prg $out/bin/$prg --add-flags \"--global-package-db=$out/lib/ghc-8.0.2/package.conf.d\"\n  fi\ndone\n$out/bin/ghc-pkg recache\n\n$out/bin/ghc-pkg check\n\n")
  , ("buildInputs", "")
  , ("builder", "/nix/store/65l6hr8snf4v823f974k97jc65i7bhvf-bash-4.4-p12/bin/bash")
  , ("configureFlags", "")
  , ("extraOutputsToInstall", "out doc")
  , ("ignoreCollisions", "")
  , ("name", "ghc-8.0.2-with-packages")
  , ("nativeBuildInputs", "")
  , ("out", "/nix/store/7axh7ilfypgpcbr6z7cn1pxmc2i0kzdh-ghc-8.0.2-with-packages")
  , ("passAsFile", "buildCommand")
  , ("paths", "/nix/store/psqd896v8zimk4skqwjj6d12kq0c1agg-unix-compat-0.4.3.1 /nix/store/8sjdv13jgxfx50ibn5pf3b03ssph2q2w-mtl-2.2.1 /nix/store/96zdy22xim9jk15wxqgbpzcbpfpmlraz-exceptions-0.8.3 /nix/store/w8599ldvh45nrnrylzj464wsdxyjsjjd-temporary-1.2.1.1 /nix/store/26mfsb6n1zhfbq0v4zd035i0b2rmf9hb-system-filepath-0.4.13.4 /nix/store/48ccfszr73vwdi1a7k4vy3pfymvw4h3w-system-fileio-0.3.16.3 /nix/store/6k6xh37hdbzdmq0fy3q5qhl5v95fxq2g-optparse-applicative-0.13.2.0 /nix/store/9wgx2lz8n546b348m52w9n9q2jc5r9nd-optional-args-1.0.1 /nix/store/1kc0s8xrx69ybafy5daifj91hyhm3zkm-managed-1.0.5 /nix/store/ds90ng8zfb4w357xcl2hj8rh7nvvkdf7-hostname-1.0 /nix/store/bqrklzmrz6cyv896yzwl12d6mxjjc2lw-unordered-containers-0.2.8.0 /nix/store/8nicxbpfhb15g3cijckqk94v38dqwvd6-bifunctors-5.4.2 /nix/store/5r1zv2b09z2g782c3654yl3hgkpr0brf-profunctors-5.2.1 /nix/store/lkcby6prbjr25k3qz6z003363zh8gy3y-vector-th-unbox-0.2.1.6 /nix/store/rj7c0igryfpsj5azw3cm1rycrrfx305m-vector-0.12.0.1 /nix/store/hiliirj7b7zfn88ispnrf0q5821mjms5-primitive-0.6.2.0 /nix/store/rnf0v6c8qmh2a2wbzyqmnjgmnspyr0bd-math-functions-0.2.1.0 /nix/store/j0i7cqqckpxhw39f98kd774mdzwlk9g2-mwc-random-0.13.6.0 /nix/store/vzvp1myg57z65z76ly4zpdf5pdr3iisd-hashable-1.2.6.1 /nix/store/z9dz7rsqwhaxzjvr5a27z8560v2mkf84-tagged-0.8.5 /nix/store/63fyw6qvhgkhxqmwwgv8xs4sbl0caq2c-base-orphans-0.6 /nix/store/wzq65liwdn3xxsh1ygagq5znkbxskr7a-distributive-0.5.3 /nix/store/nrmhs6llqi67hn48vixsp2g2nlb1h7r3-void-0.7.2 /nix/store/rpibkhq7srp0pzqjdalbi3qbclz41jy9-transformers-compat-0.5.1.4 /nix/store/l1drm6h5nj110h815v7j5z35zx1q68r6-StateVar-1.1.0.4 /nix/store/vs6qca9d20v8d7c33a45acq2jv1p5mfh-semigroups-0.18.3 /nix/store/0ks218kmsdal0wg4h1k2scgim3ma5wma-contravariant-1.4 /nix/store/7gfzzjk8bhb8ivgvak3yz68i95jn1ncl-comonad-5.0.2 /nix/store/kyrhhyfhfcsfb6dnky6gdplbrxzjwkak-foldl-1.2.5 /nix/store/7d34n79fgzs8h214wpclkk5yrlqb3ank-clock-0.7.2 /nix/store/1ldz6lpbad2hdb94fk21jjypv05kach9-stm-2.4.4.1 /nix/store/55ikgs4dqiq37nwsgqv9aanl4ipk8zww-async-2.1.1.1 /nix/store/5wvx06fk6j8rqni8zps2m67iq75gz5h2-ansi-terminal-0.6.3.1 /nix/store/mfk79qdw5jqdvgcgw8cryi8wjgldfpwm-ansi-wl-pprint-0.6.7.3 /nix/store/dyfmy4r8xpzq1wfbccw95gk1ab2s6ad6-turtle-1.3.6 /nix/store/b1fdxv2gwnswri0za4a68yrbhxxpn8bw-text-1.2.2.2 /nix/store/vsiqpgar1g1vigqkr69sf7gvqig2m6zv-ghc-8.0.2")
  , ("preferLocalBuild", "1")
  , ("propagatedBuildInputs", "")
  , ("propagatedNativeBuildInputs", "")
  , ("stdenv", "/nix/store/gzbmifyibvmkg9y497m23cdzr79kliss-stdenv")
  , ("system", "x86_64-linux")
  ]
)
```
