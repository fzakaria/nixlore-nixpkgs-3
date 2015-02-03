From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmake doesn't build on OS X 10.9 or 10.10
Date: Tue, 03 Feb 2015 18:40:03 +0000
Message-ID: <6122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6122
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a a fresh checkout of I tried building a Haskell project on both OS X 10.9 and 10.10.  I ran into an error during the cmake build.
```
these derivations will be built:
  /nix/store/x70ibdd16nr7nzswndi1niddbc670nqn-cmake-2.8.12.2.drv
  /nix/store/3x09ghn6milbfywh0hrx0mj74vfxik7q-llvm-3.3.drv
  /nix/store/9l94wsk5c9y5ynm3c298knm3460dy1dc-clang-3.3.drv
  /nix/store/dwmig6l19bhxlhq1mw2p8rqsrm92mrb2-libc++-3.4.2.drv
  /nix/store/kfvrgdpj3fjg8l3g5mxzlv5f0a28nr6k-clang-wrapper-3.3.drv
  /nix/store/2y8xb9h8f93w7k3788mzxhq6b0y87lg6-stdenv.drv
  /nix/store/q7fh64fzc8z0xhjzg4clgpckb04mb20c-gnum4-1.4.17.drv
  /nix/store/4q0399w3rn57mrnbzh452vvxzdbbnb26-gmp-5.1.3.drv
  /nix/store/16lmx09myfn0az59j4yl72aig42kv8r1-mirrors-list.drv
  /nix/store/9l50la4d2z9dyw8ycx8w2fc60yhjmidl-zlib-1.2.8.drv
  /nix/store/aw0d4al2yyaz69ch8082yigqvh81403h-openssl-1.0.1k.drv
  /nix/store/83rqz0gbv0280nixai1cwas5rhqaj9xc-libssh2-1.4.3.drv
  /nix/store/8dyn6zy44w5dp0gs63viqsn8v8klnnfp-curl-7.39.0.drv
  /nix/store/l8sgml69fgx9l3aglkqcxmnznsnkwpbn-ghc-7.8.4-src.tar.xz.drv
  /nix/store/r7fzrzmf67gzghwk6ls2y9xkcdya0zqk-gmp-4.3.2.tar.bz2.drv
  /nix/store/6c9xfii70ikkg1vyp1vg6mqxkwvp1wh0-gmp-4.3.2.drv
  /nix/store/xngb8v39qmjihky7xc6im6x2ds6b3p15-ghc-7.4.2-x86_64-apple-darwin.tar.bz2.drv
  /nix/store/m2rh3m9q0886vy061kcxzbl7gvhl70wi-ghc-7.4.2-binary.drv
  /nix/store/kv37vfd3a6jd6m9s286cacmdizj4iiys-ncurses-5.9.tar.gz.drv
  /nix/store/xpbnmnalj9lrs68dyvayagams6qms18k-ncurses-5.9.drv
  /nix/store/9nslyj0nxfjm4jk7jidnamvw68s5hdbd-ghc-7.8.4.drv
  /nix/store/f96xzcjck4w3xbn0sjlyxb117rx7bn4c-extensible-exceptions-0.1.1.4.tar.gz.drv
  /nix/store/5b2y4z6zqba0dnn93xjgli2isp6jksa2-hscolour-1.20.3.tar.gz.drv
  /nix/store/kmqf98vna1f9j4ij8ygg3cpslbxgk4cj-hscolour-1.20.3.drv
  /nix/store/1c9mnp7vkdil60ycslxjgxlm95rlwzz7-haskell-extensible-exceptions-0.1.1.4.drv
  /nix/store/8p3phbrf7grza67c5b0pzqrvshwwsyl2-test-framework-hunit-0.3.0.1.tar.gz.drv
  /nix/store/4qxs89c7jsxfkb13bam60l0hhy7r0cgk-hostname-1.0.tar.gz.drv
  /nix/store/98g9h6b1lpa5ygflqlz1v0lb3dacz8ch-haskell-hostname-1.0.drv
  /nix/store/pm2zjcr76lw0ajnnmnsnzz4dmkwp1gj8-random-1.1.tar.gz.drv
  /nix/store/h768fj72lfmp5ymsy845i2svpblm15rl-haskell-random-1.1.drv
  /nix/store/j17nbn1wmi06x25ksrdzwmxmhqnh9ixa-test-framework-0.8.1.1.tar.gz.drv
  /nix/store/ga2kvzm0s74znih5s4pfvyblwaff43vg-regex-base-0.93.2.tar.gz.drv
  /nix/store/n9j668d2zngp05dzgshl0wihpqy2j3j3-mtl-2.1.3.1.tar.gz.drv
  /nix/store/lp8p230rz4a0ibqg3lxlg33qzvcc9n68-haskell-mtl-2.1.3.1.drv
  /nix/store/1a0fj8hilbvir46bld2p62f0dn7lcwc9-haskell-regex-base-0.93.2.drv
  /nix/store/xh1hy6l5dnm1v17nqglzfr2h5c4h0wpq-regex-posix-0.95.2.tar.gz.drv
  /nix/store/jmicb5drd5nzagn6ahx9rl0d08crxlw0-haskell-regex-posix-0.95.2.drv
  /nix/store/067gf7myyy8b9s7y327yv3g2z5c2j2ff-text-1.2.0.4.tar.gz.drv
  /nix/store/760i8404mylbpbci83wqfac506xpq0ij-haskell-text-1.2.0.4.drv
  /nix/store/l634xj9nc731kf35w3ckjwfm7l07ifl9-xml-1.3.13.tar.gz.drv
  /nix/store/jsi7bgsvmcbcsnqxsczc8n9jw9lcm06s-haskell-xml-1.3.13.drv
  /nix/store/dby82ianbg4291g9sl7zx3fv893gm1fp-ansi-wl-pprint-0.6.7.1.tar.gz.drv
  /nix/store/x1imksafwncma3wpparjl1hl9cc3jnpc-ansi-terminal-0.6.2.1.tar.gz.drv
  /nix/store/rmal2cmpyrvb650gsm7nmdsbd6v5p8xw-haskell-ansi-terminal-0.6.2.1.drv
  /nix/store/ks24sw9rl1yzhdmmhz0kvdvmqzfl4h97-haskell-ansi-wl-pprint-0.6.7.1.drv
  /nix/store/r6y100d48vl0nksnwh3wdfzkq8a30w74-haskell-test-framework-0.8.1.1.drv
  /nix/store/9mqbnh2gxswywwxv3r23xmkdsnm3j3ak-HUnit-1.2.5.2.tar.gz.drv
  /nix/store/w1hlvg8jdm4f6nd3js5dk81ygpgkz4vk-haskell-HUnit-1.2.5.2.drv
  /nix/store/5kav5f22k77ba2awddsmvjashgskx75q-haskell-test-framework-hunit-0.3.0.1.drv
  /nix/store/73y3ghddagjdbvciil8h3wwqqz67n5wd-stm-2.4.4.tar.gz.drv
  /nix/store/8mffqfwckfycyf3gn10z5ky21vcyk75f-haskell-stm-2.4.4.drv
  /nix/store/w7q0wgz65sgzjjjprm5spf6a2bnw0a80-async-2.0.2.tar.gz.drv
  /nix/store/41wd1dqwkjkdqah3giwkz7481cqjl4vy-haskell-async-2.0.2.drv
  /nix/store/jm54157dky9ajjgkzqwd5wjhpv7pvrhg-tagged-0.7.3.tar.gz.drv
  /nix/store/7zihhl1gdv02mly8cg9hijwqd5frpvv8-haskell-tagged-0.7.3.drv
  /nix/store/gxmic5p785jd85c9hmd4lsjh4a958jqv-tasty-smallcheck-0.8.0.1.tar.gz.drv
  /nix/store/8yj1rm7d8h6sf7ldlwl0x7khsyz015kh-smallcheck-1.1.1.tar.gz.drv
  /nix/store/8nim9zgam3xlpprv0iklzzwzhimsy16d-logict-0.6.0.2.tar.gz.drv
  /nix/store/j2nc4h014s8ycsqcp281rwwaylsp5hjp-haskell-logict-0.6.0.2.drv
  /nix/store/s63387a5pcy1zcixkqqkjc9ydv6misl5-haskell-smallcheck-1.1.1.drv
  /nix/store/kcvd08afdqwc9hwgcdvb6f8zdnqrbjai-unbounded-delays-0.1.0.9.tar.gz.drv
  /nix/store/bd1wdq0rcqrmxn2gsynh9dcp9b540yiz-haskell-unbounded-delays-0.1.0.9.drv
  /nix/store/rrm59h5lzvh2sgcwf3wk2ysw36l0c3v5-parsec-3.1.8.tar.gz.drv
  /nix/store/s7wg2lvmpijb7qh1cblpznxh19947g7q-haskell-parsec-3.1.8.drv
  /nix/store/sl6d183ss9796zrf7s1qz7v11gi3xyap-regex-tdfa-rc-1.1.8.3.tar.gz.drv
  /nix/store/hcmvwnyif2sdpjidls4lhg0c87k8wnbd-haskell-regex-tdfa-rc-1.1.8.3.drv
  /nix/store/z03h690ad07rlizip8mj0k5i3b51df08-transformers-compat-0.3.3.4.tar.gz.drv
  /nix/store/aqr7hyhng7zv50dcdf83j4h97zznnmm2-haskell-transformers-compat-0.3.3.4.drv
  /nix/store/rd7y8vh2ygs3v188i4ppcvv0a53fcva6-optparse-applicative-0.11.0.1.tar.gz.drv
  /nix/store/sr41g7npjrmi17gnqz5x7xynn1khr2f2-haskell-optparse-applicative-0.11.0.1.drv
  /nix/store/xya1af7cd1qwqggbw89h7lfw355vwf6z-tasty-0.10.1.tar.gz.drv
  /nix/store/w9iwnv6kvbyzr6p37c4ivry16ymljzb3-haskell-tasty-0.10.1.drv
  /nix/store/00zvmjrmxhybq425d6p9x1kyjwnxsafd-haskell-tasty-smallcheck-0.8.0.1.drv
  /nix/store/01faias10srhmrkb8v4qx0kdh440fjb0-digest-0.0.1.2.tar.gz.drv
  /nix/store/bpjr5z0cn2hw811kb0l3acww72y8qiw5-tasty-ant-xml-1.0.1.tar.gz.drv
  /nix/store/pai40g7iny9bjkmwp695i7r1ixsq7xma-generic-deriving-1.7.0.tar.gz.drv
  /nix/store/bw6k6zy1l1ivk703cx34qpqxv6xmib1n-haskell-generic-deriving-1.7.0.drv
  /nix/store/5j5j6ys01pbj5hk6pzf1a1ym4nd8wyls-haskell-tasty-ant-xml-1.0.1.drv
  /nix/store/9sbb83j2a5hkrrjw5md29y4hy792ifqb-pcre-light-0.4.0.3.tar.gz.drv
  /nix/store/pag810l6n9ximsda62qk788d4g3441dw-pcre-8.36.drv
  /nix/store/czhdx4whcizmnpwx5rb3djn9vdxrmbqs-haskell-pcre-light-0.4.0.3.drv
  /nix/store/vdgmj8cfc525n48fb5qwcmwfcwcnyi8w-tasty-hunit-0.9.1.tar.gz.drv
  /nix/store/fngf21p9cvv318dw6wc310iyr82ngkg4-haskell-tasty-hunit-0.9.1.drv
  /nix/store/n9qchg15s5h6ac2i86bd7zi3xayx8375-tasty-quickcheck-0.8.3.2.tar.gz.drv
  /nix/store/ggwmhif1ibh54r5k73mn6cly6g4irrvm-tf-random-0.5.tar.gz.drv
  /nix/store/sfrk0y44hprxfmdvq9yrwrwkpafxdmbq-primitive-0.5.4.0.tar.gz.drv
  /nix/store/i17jik2f72pq1q2knh770m82j79720ip-haskell-primitive-0.5.4.0.drv
  /nix/store/gx1s4qi1x6qbznap8l4ccsikp06id5yp-haskell-tf-random-0.5.drv
  /nix/store/iiphzbv33q11h52kjhhgzlhxn2dlwkh2-QuickCheck-2.7.6.tar.gz.drv
  /nix/store/nzw89kxkq35kvnyg8gk7p0qdqqc9i8mz-haskell-QuickCheck-2.7.6.drv
  /nix/store/bf0z2j6ckij3acq992bn4771za6jzrjf-haskell-tasty-quickcheck-0.8.3.2.drv
  /nix/store/cb3gp1iwqs0nrmgln6fb0zayd77gkzny-scientific-0.3.3.7.tar.gz.drv
  /nix/store/7a2x8msgxfxv70xknfpqhjxrh0vwmb49-hashable-1.2.3.1.tar.gz.drv
  /nix/store/fcdgxf0js2pf8yvbnwws62mlndqkml73-test-framework-quickcheck2-0.3.0.3.tar.gz.drv
  /nix/store/xrbla5z19c4247wx8b1mbhknxqgi3z85-haskell-test-framework-quickcheck2-0.3.0.3.drv
  /nix/store/yqacskwk9ysi3c0a2fa1vykrswwwiz8f-haskell-hashable-1.2.3.1.drv
  /nix/store/0390bbc4nn8apnn1zr8plm3cl0y57axi-haskell-scientific-0.3.3.7.drv
  /nix/store/chzlzf68pl65yizl7w3i6zhps3bvlkb2-utf8-string-0.3.8.tar.gz.drv
  /nix/store/mswf02cm1n4xyaaxlcxpp11j1hkk0yl7-utf8-string.cabal.drv
  /nix/store/ffrmc86a8al3zmf7dcrmhyihl6kj44ay-haskell-utf8-string-0.3.8.drv
  /nix/store/sa9s28ygjlbcjgx3pij7f1m9m111jwqk-safe-0.3.8.tar.gz.drv
  /nix/store/hl2w2bfml0b7bcmwgvh01sial3ycqpb9-haskell-safe-0.3.8.drv
  /nix/store/mkvh2y9jsnarc56xab9662rj3mdp90vv-uri-0.1.6.3.tar.gz.drv
  /nix/store/03y8vh39j53ch96qzwfdj31d6mmk3pv2-haskell-uri-0.1.6.3.drv
  /nix/store/056g9adkii053hr9qv2hasffx3h174jb-silently-1.2.4.1.tar.gz.drv
  /nix/store/07ph1w10zjlvaqmdqi22pb80a5vy4g0y-reducers-3.10.3.tar.gz.drv
  /nix/store/1hs7rcd6z58i8jb6hc22lpzdwvjpkg2n-hspec-2.1.3.tar.gz.drv
  /nix/store/6c8dbifrdql066hd3rrv0ijgzidzdlbg-hspec-expectations-0.6.1.1.tar.gz.drv
  /nix/store/byqzhvzhjzx1gqi0ngb165ij4fdcl3z6-haskell-hspec-expectations-0.6.1.1.drv
  /nix/store/0bp0hwi4rqsdmp4y37jdbplaf6ikim18-setenv.cabal.drv
  /nix/store/scram090hc71y51c9vdfk4c61wpjq2mh-setenv-0.1.1.3.tar.gz.drv
  /nix/store/c8bpfkr6nmhms8dg77lrzismgsb434yy-haskell-setenv-0.1.1.3.drv
  /nix/store/k13x2r5qdd6nbp118sbbrr8m2fyblryn-quickcheck-io-0.1.1.tar.gz.drv
  /nix/store/cpg4jrgn2iwfw5jvwwvmzh40mz0a0arl-haskell-quickcheck-io-0.1.1.drv
  /nix/store/cbnajjzzi4yni84lfsfngll6hf7nhfwg-hspec-meta-2.0.0.tar.gz.drv
  /nix/store/jikzg2m5xk5hwigw4a1h1sfr5k9q3mqa-haskell-hspec-meta-2.0.0.drv
  /nix/store/mbnqviw22hhak0c9bbhapb5c788hfrg3-nanospec-0.2.0.tar.gz.drv
  /nix/store/8vmr7h4bwmb0j17xqifcb8vsjy2476y0-haskell-nanospec-0.2.0.drv
  /nix/store/nq4nnkk4r9xwyg4fkhyb0q625v4f8zgn-haskell-silently-1.2.4.1.drv
  /nix/store/xgd1pcam0acx22zfi9zypdzyizpzy8bj-hspec-core-2.1.3.tar.gz.drv
  /nix/store/mr26d6p36hi6b7k7n8d74fdx2j71ymbq-haskell-hspec-core-2.1.3.drv
  /nix/store/raa7bjhwl7mqxa9ncsk9xjg2rdxijbr7-hspec-discover-2.1.3.tar.gz.drv
  /nix/store/wvj5pdxzp46npc38brygkffd2l6a57bq-haskell-hspec-discover-2.1.3.drv
  /nix/store/68xsjhxxkj1awccwf6mzqwric6sv5pms-haskell-hspec-2.1.3.drv
  /nix/store/9ix1k2q217dqw1kzk1iwjvn4r5hpq7w8-http-date-0.0.4.tar.gz.drv
  /nix/store/7myzgl9gr837qq5pwrapz27p4ad8j0hf-errorcall-eq-instance-0.1.0.tar.gz.drv
  /nix/store/yyawxcynvrqb9vjd8mbrcgfvxyphmnzn-haskell-errorcall-eq-instance-0.1.0.drv
  /nix/store/z0hpk9v4gx2xc5shm21wzm0s2mlrgmsb-base-compat-0.5.0.tar.gz.drv
  /nix/store/dxy8dnky9gaab3zmk92xb5ph8rday66f-haskell-base-compat-0.5.0.drv
  /nix/store/l1ca6wv1p4xk1fq09vflkmf2cdq2mfjr-ghc-paths-0.1.0.9.tar.gz.drv
  /nix/store/idldh7rfi6393i58rjhzc72yg92jlfvi-haskell-ghc-paths-0.1.0.9.drv
  /nix/store/iz4s87yf8892wf3zny5inpj260bib8z4-doctest-0.9.12.tar.gz.drv
  /nix/store/wm4r0a6qiaadh3yqh7mlvz99yqq58lvc-stringbuilder-0.5.0.tar.gz.drv
  /nix/store/v3b1i6gxbi4yrlz80a55bcbllszk4ywp-haskell-stringbuilder-0.5.0.drv
  /nix/store/jfhf4nnjq2kj1yffx3vfqv6ij0mnm0hr-syb-0.4.4.tar.gz.drv
  /nix/store/wi43ym9pvhrjil1d62lnadyp2bv56bv3-haskell-syb-0.4.4.drv
  /nix/store/b9bb5k2vrc2cfyhgrh42vdl97q6gc79m-haskell-doctest-0.9.12.drv
  /nix/store/iabhrinxzm0m6hzhp3vivdbfc7pwpkq4-vector-0.10.12.2.tar.gz.drv
  /nix/store/g2snbsfz8y46dpq4gsvs3av94lsxd2fj-haskell-vector-0.10.12.2.drv
  /nix/store/rpma52d0cmnhif8cs3id833l30498ag3-attoparsec-0.12.1.2.tar.gz.drv
  /nix/store/h252yhxazm8vajw5r0cj4ykdfnpxag7i-haskell-attoparsec-0.12.1.2.drv
  /nix/store/0b9n7pfvahgas2xk8yrqqqbhlqa6plgf-haskell-http-date-0.0.4.drv
  /nix/store/g5xf8bhl75nr0msihqkvl9g4jrpf65g6-ChasingBottoms-1.3.0.11.tar.gz.drv
  /nix/store/0g0zsvm0z53g2fxrxqhh2k50xvvsb7wh-haskell-ChasingBottoms-1.3.0.11.drv
  /nix/store/0jchvcz42h6z62q65s9i1wr0wg8wwll7-crypto-numbers.cabal.drv
  /nix/store/vkg64prsfsm037cxyfyasww9pqmpxp4h-split-0.2.2.tar.gz.drv
  /nix/store/w7228v5dx0qgvh8galy7jfix1sncwnmx-split.cabal.drv
  /nix/store/0jwr0pmafkb36w10srhv0mrmnvns8l89-haskell-split-0.2.2.drv
  /nix/store/dsdsw3lva39zb4p1v4d1nanw0jh0mxym-polyparse-1.11.tar.gz.drv
  /nix/store/0pgp55snr98f6dw7ccgaa67xkbhw38rl-haskell-polyparse-1.11.drv
  /nix/store/5wkkrp78dd42n70f23d6ysar30b8086p-tasty-golden-2.2.2.4.tar.gz.drv
  /nix/store/iff0gmry7zf16sg6jpqwg1njwz7v64ay-temporary-rc-1.2.0.3.tar.gz.drv
  /nix/store/sb63qd6pxnhca3pfrf8jhxbi44p4463f-exceptions-0.6.1.tar.gz.drv
  /nix/store/v99nf12ipad816gl1xnjcva6v4w57k0c-exceptions.cabal.drv
  /nix/store/wldf217444biabnr902q03k43jxacnr3-haskell-exceptions-0.6.1.drv
  /nix/store/klmrg49cg3aav0l9c1ji5b4wcfml6nlx-haskell-temporary-rc-1.2.0.3.drv
  /nix/store/106cl0nli27npakklhgkqbvn011aghc9-haskell-tasty-golden-2.2.2.4.drv
  /nix/store/14z6r31j81cnrjbqmshrn3a7r4n1zkx5-data-default-instances-dlist-0.0.1.tar.gz.drv
  /nix/store/17djg8fdjhc8d01znkk0vd3hxywnbwzs-byteable-0.1.1.tar.gz.drv
  /nix/store/18q3rcdxw58myr5yi36slf9iz8bhrkxh-hspec-wai-0.6.3.tar.gz.drv
  /nix/store/h3iqjy26dl2i66m7rqrjiqkhb2bfllgz-MonadRandom-0.3.0.1.tar.gz.drv
  /nix/store/19clzhbrmlb4fsnflcpdrkiqqnw1dc0r-haskell-MonadRandom-0.3.0.1.drv
  /nix/store/k6lcvpg591482q4nna71f6xar4gj4963-case-insensitive-1.2.0.4.tar.gz.drv
  /nix/store/1qz8p8y78g7pksclf99sf2j8h2n77ixh-haskell-case-insensitive-1.2.0.4.drv
  /nix/store/3c00kmraim4aqpzw2pl1ilavhd968rxl-quickcheck-instances-0.3.10.tar.gz.drv
  /nix/store/hbap3cssvx83qr6bncadrkzbzkkb5ydk-unordered-containers-0.2.5.1.tar.gz.drv
  /nix/store/sxz4mdhgpvvzmsciv39mxjylw6807bm3-haskell-unordered-containers-0.2.5.1.drv
  /nix/store/6gf5gz9cg8ddk77q9fsaf88g321vy4m7-haskell-quickcheck-instances-0.3.10.drv
  /nix/store/c2mxminsw1jdf6dv6s1rn84rm2cy7qdy-http-types-0.8.5.tar.gz.drv
  /nix/store/dfmy61xwwynjl825zb219ws5xqf6zx6z-blaze-builder-0.3.3.4.tar.gz.drv
  /nix/store/nq5w30vn3ilvi46xgzz5bc3vzry3h1by-haskell-blaze-builder-0.3.3.4.drv
  /nix/store/1pacin9138dwvc83c9j2mk8vzjvimz89-haskell-http-types-0.8.5.drv
  /nix/store/x25yw2xyx0zj412g8vfmqbaqw0dxs04g-base64-bytestring-1.0.0.1.tar.gz.drv
  /nix/store/2n69sv6qvlfxd0ahp5rcwlfvijz6rhn1-haskell-base64-bytestring-1.0.0.1.drv
  /nix/store/jv8khpbi9n1aayy1bf97f1fqch6f27p7-network-2.6.0.2.tar.gz.drv
  /nix/store/3gn4l7zwv7ydanlii4m88m5n6fx9839a-haskell-network-2.6.0.2.drv
  /nix/store/85apyfy0z6lxx9vsybmz7l198h7vayws-cryptohash-0.11.6.tar.gz.drv
  /nix/store/v8j73yqjhlfkq4sar3ga07bwmfh84h4d-haskell-byteable-0.1.1.drv
  /nix/store/7q1h4mmfjnrn0z4z5mnip556yxmxd51h-haskell-cryptohash-0.11.6.drv
  /nix/store/yy84ck2kr4h68jihzvakfh8w4gba5784-network-uri-2.6.0.1.tar.gz.drv
  /nix/store/9m47zj53gaif5hbr67bx1p989p9jf9z0-haskell-network-uri-2.6.0.1.drv
  /nix/store/hsr5r0wihis8ibh9gqx0d7y8p573phmj-dlist-0.7.1.tar.gz.drv
  /nix/store/bpc24h86d4wad570011zzcbrg61277bl-haskell-dlist-0.7.1.drv
  /nix/store/f0g10x7c79pd1vbkb38cki33c8ax7jr1-aeson-0.8.0.2.tar.gz.drv
  /nix/store/a53dilbrsscq02j7nd9a86cbw1vxjgz5-haskell-aeson-0.8.0.2.drv
  /nix/store/jgzy80gzsjmhdi6h6kmsz1k4w9hp7cii-semigroups-0.16.1.tar.gz.drv
  /nix/store/jzxgz1nlr1xargi29z7yrsdqihm8q5c2-nats-1.tar.gz.drv
  /nix/store/zanvhny3paanrhw4fds9mzdg9w9qhqik-haskell-nats-1.drv
  /nix/store/d4m9xvbnvsy1v71qa3ljbwahm5bl8607-haskell-semigroups-0.16.1.drv
  /nix/store/mq9f4824xpn3lv8iillavl5hb5zhlijv-jwt-0.5.3.tar.gz.drv
  /nix/store/dm59jh1amaqhj3mbsjh4ppvfb94hwq6q-data-default-0.5.3.tar.gz.drv
  /nix/store/jbvk826rgv52hy47my92qwzynfhyzc0d-data-default-instances-old-locale-0.0.1.tar.gz.drv
  /nix/store/75zlr1r9p8z63h11ci78wlxp28f58a56-data-default-class-0.0.1.tar.gz.drv
  /nix/store/k64qdhj5paszx5zd9fvwgc2ranak9nq1-haskell-data-default-class-0.0.1.drv
  /nix/store/gha3gbipjn1wlm55igfg6s3hndvjycja-haskell-data-default-instances-old-locale-0.0.1.drv
  /nix/store/nmhi3virg121yv7qi8xkabrawqv8f7ba-data-default-instances-containers-0.0.1.tar.gz.drv
  /nix/store/lzajmkccmqvglvwkvb9l7sdda3f555mp-haskell-data-default-instances-containers-0.0.1.drv
  /nix/store/pc0ql1la8ynlbawv059lsmj2n156s9vs-data-default-instances-base-0.0.1.tar.gz.drv
  /nix/store/qcdsv69iq3781r1684hd8s7gssm8gr2j-haskell-data-default-instances-base-0.0.1.drv
  /nix/store/zy71xzyvvd6vydqp6v0svy6hb77ydsz9-haskell-data-default-instances-dlist-0.0.1.drv
  /nix/store/pf890dd3q5605g9v0m6dki2462a7m5dd-haskell-data-default-0.5.3.drv
  /nix/store/1a3dk71alqi5glw9sq45ry936hfix536-haskell-jwt-0.5.3.drv
  /nix/store/1fdpsma4l8m9fcpwwxk9w5shhhxywz9q-tls-1.2.16.tar.gz.drv
  /nix/store/amhjmpnyvpfjkzcg8lsif6g49ynif3aj-byteorder-1.0.4.tar.gz.drv
  /nix/store/1rykkpchyspjabmr7m1ppngmig5876kv-haskell-byteorder-1.0.4.drv
  /nix/store/9pxahjmi6fx46g4d8zidb28d6vkghllg-auto-update-0.1.2.1.tar.gz.drv
  /nix/store/hafrqk0xm3wdpl0mkdlnkijm2wiy7d21-haskell-auto-update-0.1.2.1.drv
  /nix/store/x9zrfga0q9x7ffhgnl7hmdgdw7v9ba6x-fast-logger-2.2.3.tar.gz.drv
  /nix/store/1znyl8i1zx29fvyd20jjac441k1c225d-haskell-fast-logger-2.2.3.drv
  /nix/store/ms13vly2iii9151b65bkdz8465wbbn68-asn1-encoding-0.9.0.tar.gz.drv
  /nix/store/cy6gkivv86a1xnf7y3fzh1k76dljhcic-hourglass.cabal.drv
  /nix/store/xa0pds4ffl7vjk76wr74jc9vsmq0860a-hourglass-0.2.8.tar.gz.drv
  /nix/store/qw45yx42afl0fjy0dikr8hd9szhmxsm7-haskell-hourglass-0.2.8.drv
  /nix/store/vzr1b5q648ia5ld9masl57rvg8d036z0-asn1-types-0.3.0.tar.gz.drv
  /nix/store/sdkr65qvsy9s85iavd2ydkh9xrb02lqs-haskell-asn1-types-0.3.0.drv
  /nix/store/2h7dpnzzmvqgpw8dkdd2dghqzq0zx5q9-haskell-asn1-encoding-0.9.0.drv
  /nix/store/i6m1y1g4ggyygjx5zdfw3dln5m33py6q-crypto-pubkey-types-0.4.3.tar.gz.drv
  /nix/store/26bl63rxsl2d9nl8zpnwjiqwbrr5a74z-haskell-crypto-pubkey-types-0.4.3.drv
  /nix/store/b20pzhc4rpm2g4xp9wyichx0d3kckf31-x509-store-1.5.0.tar.gz.drv
  /nix/store/m023bjrkh1fx5217mda4km3j895jv13b-pem-0.2.2.tar.gz.drv
  /nix/store/iaf78yvyj5ljyji9v91mrl3fmz7swc5p-haskell-pem-0.2.2.drv
  /nix/store/x9fs3fgwhjka48kk8lka7l2k9d68b3sz-asn1-parse-0.9.0.tar.gz.drv
  /nix/store/58r9wqbgzsas25zdqdx0rny38982gzja-haskell-asn1-parse-0.9.0.drv
  /nix/store/b448ng6kmnckqr0m7r6i15cdqf7n9vgl-x509-1.5.0.1.tar.gz.drv
  /nix/store/kla2w99gx4f55sab2g5wnwhkhz6kl608-haskell-x509-1.5.0.1.drv
  /nix/store/i55ackblibrdy12djckn42i8y3gi2b3l-haskell-x509-store-1.5.0.drv
  /nix/store/jrsw1x3y7dkik5g19hnkzin5mmamx2bb-x509-validation-1.5.1.tar.gz.drv
  /nix/store/773slhz31h6nia8ag3jgdww8gh6hzmkj-crypto-pubkey-0.2.8.tar.gz.drv
  /nix/store/a43pgmilvlaz4cnw553nrdbjka2hd98l-crypto-numbers-0.2.7.tar.gz.drv
  /nix/store/krndczz20zwgr0xwj3kmbd3mc0q32mwy-securemem-0.1.7.tar.gz.drv
  /nix/store/6hjsvxyyd2f20pyp8fj36zwzq4k6a5sd-haskell-securemem-0.1.7.drv
  /nix/store/n0sh8k6wa0xgwxnb5gw26fahkfl39wl5-crypto-random-0.0.8.tar.gz.drv
  /nix/store/qsampamjzdsi04dxnkl4wf3ixckzdvlc-haskell-crypto-random-0.0.8.drv
  /nix/store/9iib7wpmavnni7ck8gfkk1lc81s9p9vr-haskell-crypto-numbers-0.2.7.drv
  /nix/store/ll84y0jcrdh2ziiwx824rsa0xqvfh8rd-haskell-crypto-pubkey-0.2.8.drv
  /nix/store/21p8nn8bb4q7z5ppp93fdvsmfcnm4msv-haskell-x509-validation-1.5.1.drv
  /nix/store/8d9jbix9a448s1k2n2c8ml08r9ssfv2l-transformers-base.cabal.drv
  /nix/store/hngn9gfvbhm4xak5b36xhg6f0p41hx05-transformers-base-0.4.3.tar.gz.drv
  /nix/store/higjxms0r6jjjhlcdr4sfmicjp4shhsp-haskell-transformers-base-0.4.3.drv
  /nix/store/yb9vyaacx2nir2syzy7f6nq9r0sd9142-lifted-base-0.2.3.3.tar.gz.drv
  /nix/store/2s0flkw5nkmlgfs420xngqrmb7w0by4j-monad-control-1.0.0.2.tar.gz.drv
  /nix/store/yy2kyisa8r1baa2j7rxzj0fpjm86fmj9-haskell-monad-control-1.0.0.2.drv
  /nix/store/cxf181j14mi408bjxc49vfsky16wc7jy-haskell-lifted-base-0.2.3.3.drv
  /nix/store/wjbz9bwp2ibpddp9cw003zs8p3ybqmib-resourcet-1.1.3.3.tar.gz.drv
  /nix/store/rnjsd07sh1vhhvcb8wyawn2rpda7wflv-mmorph-1.0.4.tar.gz.drv
  /nix/store/zj0b27nfw9m80jyj3f69wn821wls1a66-haskell-mmorph-1.0.4.drv
  /nix/store/25ip9cf7mhvdkaw1xwfmh4qsbmp9p6xm-haskell-resourcet-1.1.3.3.drv
  /nix/store/54v8qv31vjs3iw27pv2kya19h6af129d-crypto-cipher-types-0.0.9.tar.gz.drv
  /nix/store/62zc89z3ybvdylw8gj1h207cwg41z5av-haskell-crypto-cipher-types-0.0.9.drv
  /nix/store/645wbkcxpcqh2pqwq0zmkyw5cwl3zicd-cipher-des-0.0.6.tar.gz.drv
  /nix/store/cng6rwai8gypcs5a97r8j0czjssp7nzn-crypto-cipher-tests-0.0.11.tar.gz.drv
  /nix/store/qq7zxfc55g9kkp2v56gryv4ds4b8gd7d-haskell-crypto-cipher-tests-0.0.11.drv
  /nix/store/2y1gm3myy3fa4h0nivdgjlsiqxyd47cc-haskell-cipher-des-0.0.6.drv
  /nix/store/303szwf0i0rjcjrh8cjqwjkglq110yi4-clay-0.10.tar.gz.drv
  /nix/store/35wpsyib7v1h513xa8jl7i4fgsh7j2vw-SHA-1.6.4.1.tar.gz.drv
  /nix/store/36xg1sjysw5f6af28daigkar6w6cj9jj-distributive-0.4.4.tar.gz.drv
  /nix/store/385f4i7xgp58yyz4laz6ynppxab9lqaf-kan-extensions.cabal.drv
  /nix/store/3drygnh4wfp7yxwy4mv5i1p6ypb95bcv-stringsearch-0.3.6.5.tar.gz.drv
  /nix/store/9iiksfyplfawjbq7bhch6nhgsxr2x4d2-cipher-rc4-0.1.4.tar.gz.drv
  /nix/store/3lx8gh2k53hqdc2fn0ysmhgclp7rlfza-haskell-cipher-rc4-0.1.4.drv
  /nix/store/n0wmccn45l6smswfw9krdxsp47xwhf5p-cereal-0.4.1.1.tar.gz.drv
  /nix/store/jnfznxjwdf9rbhyixikqawlgf8f61y1c-haskell-cereal-0.4.1.1.drv
  /nix/store/wm2140xdjbgb8idjzr9x66i2f97kbma0-punycode-2.0.tar.gz.drv
  /nix/store/3m3j7rngq4w5635apnvr3g9q0sxmrsn9-haskell-punycode-2.0.drv
  /nix/store/iinnxl4qb6yn5p60i38ad55vdifwh1zk-blaze-html-0.7.1.0.tar.gz.drv
  /nix/store/dc1x6307a7z01c9v8cxz0kx3pavpfqnr-blaze-markup-0.6.3.0.tar.gz.drv
  /nix/store/kyx44hr6wk51l95iz0szy20pcxzq36x2-haskell-blaze-markup-0.6.3.0.drv
  /nix/store/3r0pcbrjsn9961zdryyi0lxg67ip7yrl-haskell-blaze-html-0.7.1.0.drv
  /nix/store/3vgmkdsm9snn2479h1m7zwmb58k30hi3-regex-compat-0.95.1.tar.gz.drv
  /nix/store/3yz8y9g9yxh8100pq4jymcdrgpr5jy3n-haskell-stringsearch-0.3.6.5.drv
  /nix/store/440x73sdzjfipqbiyh7qmc1j6mwrxzar-unix-compat-0.4.1.4.tar.gz.drv
  /nix/store/4kzv0x828jrq07ch6nh8c0h8g2x3wgzd-either-4.3.3.tar.gz.drv
  /nix/store/6xdg2ws6j8mm01r2lxljyy39sva5dfvn-haskell-regex-compat-0.95.1.drv
  /nix/store/baqnmpv357dk6annpb85rq4mznrvfr0b-wai-3.0.2.2.tar.gz.drv
  /nix/store/svnx5xrsdqhhdpw05d13gkz54wxnmf6j-vault-0.3.0.4.tar.gz.drv
  /nix/store/k49sc0h85cncacdndcr9qkww5shmjhds-haskell-vault-0.3.0.4.drv
  /nix/store/f2axhwsnf87wbdcib8b58wd1sgzyva2n-haskell-wai-3.0.2.2.drv
  /nix/store/daz8pckpa6p8s9mgnr3l2abcfsj84yal-easy-file-0.2.0.tar.gz.drv
  /nix/store/c6q7gxplaxvz8fwnck7ijs6jld4lqx4g-haskell-easy-file-0.2.0.drv
  /nix/store/d7yfn88l9rb5b2s0pcz42cdzfx0mlawr-unix-time-0.3.4.tar.gz.drv
  /nix/store/m41l50m413vd8nliimlbsfxwcafqpinl-haskell-unix-time-0.3.4.drv
  /nix/store/wmdayx28rxdfckqp078vl8ih4f1i9bcw-wai-logger-2.2.3.tar.gz.drv
  /nix/store/5dz25xh55n6p8ly602lhrlkc42g9zc99-haskell-wai-logger-2.2.3.drv
  /nix/store/kb0ay00wpl59kfxl61ghpl439q2arrnb-zlib-0.5.4.2.tar.gz.drv
  /nix/store/741i0yy89hb2hxq1djqiyqnx84qrfdb4-haskell-zlib-0.5.4.2.drv
  /nix/store/9cjzzykk1bacgiw8x6xar1mqw0cjf38i-wai-extra-3.0.4.1.tar.gz.drv
  /nix/store/a6q5vm6vqpbbv0j3gbhdzrjwlnw2nd65-haskell-unix-compat-0.4.1.4.drv
  /nix/store/d2ij27832hn0rgmwqwr5fmxnkgz8ag6m-void-0.7.tar.gz.drv
  /nix/store/fhp7nml5pr8b0xg1mfjcvp758rx4lrir-haskell-void-0.7.drv
  /nix/store/znbv83sf8z8yxr8h83hj9wbpb291l1vg-word8-0.1.1.tar.gz.drv
  /nix/store/hggwdf0p3pvajd3wjrxgqib0ghayn7q6-haskell-word8-0.1.1.drv
  /nix/store/kni3b2xybdjzkd9g58njarn0ff5izjwv-streaming-commons-0.1.9.1.tar.gz.drv
  /nix/store/jdmljrvmsnmz3qxhh4cnndn4bc3jzx5a-haskell-streaming-commons-0.1.9.1.drv
  /nix/store/p5j0cx3fvry56h1iys3ihmzs7mzk5gr3-haskell-wai-extra-3.0.4.1.drv
  /nix/store/a36kb0fgza90j5sq8rqf6y1mls8rhhn9-haskell-hspec-wai-0.6.3.drv
  /nix/store/icnx40afavl0587cica57ka3mirfhls9-scotty-0.9.1.tar.gz.drv
  /nix/store/spplq7hpac6jagxikzx87n8m8h70s7rn-appar-0.1.4.tar.gz.drv
  /nix/store/lxfshx3cc007m985r49848fxx5ym7y8p-haskell-appar-0.1.4.drv
  /nix/store/wz742ribm6hz1f46hwdxjx32lb1w1jdi-iproute-1.3.1.tar.gz.drv
  /nix/store/ghsd1wg34jia4i4khkp46jgw2295xsxa-haskell-iproute-1.3.1.drv
  /nix/store/ssph8bi91rfqq44zqw4qyl8big1kir1w-simple-sendfile-0.2.18.tar.gz.drv
  /nix/store/wrq70hwydb1mzwlz3vkjf47dds964bjw-haskell-simple-sendfile-0.2.18.drv
  /nix/store/z1z9nnddj9pv3hyw2dygmszi00wrmimy-warp-3.0.7.tar.gz.drv
  /nix/store/k65m7k28b2v7sd3vg7w4kz5qxs7l2wfg-haskell-warp-3.0.7.drv
  /nix/store/4xajk2hqzzypsrilvihacyxlqlzd1ha4-haskell-scotty-0.9.1.drv
  /nix/store/7769zybmppc2r8b14pvzqgszqr78rcsb-haskell-distributive-0.4.4.drv
  /nix/store/cqipbinwpyhzpvwydrn8wnjxbrs95hz9-contravariant-1.2.0.1.tar.gz.drv
  /nix/store/sa2rj26y8qa7xl0ik0nd3xgcfijy1aa5-contravariant.cabal.drv
  /nix/store/r47hc3ih853w1jdd30qkjzxgginby25r-haskell-contravariant-1.2.0.1.drv
  /nix/store/xa62ws0rxwxrz4vm89cx4ml6mk3vzyn6-comonad-4.2.2.tar.gz.drv
  /nix/store/55xkfy36a7pzmjzjpjah0crl3k56rcbf-haskell-comonad-4.2.2.drv
  /nix/store/5i41gds1w4q7gm07whq75q54gidagcka-libiconv-1.14.drv
  /nix/store/5iq0qxyyly8d6pzkk2wbvz3586z7m26j-parsers-0.12.1.1.tar.gz.drv
  /nix/store/7acmm3c6fpz6hjk5pfk00w8kim17h3fr-language-haskell-extract-0.2.4.tar.gz.drv
  /nix/store/s9hvh7nhqpqlanlsnkajk2wjq83d08l3-haskell-language-haskell-extract-0.2.4.drv
  /nix/store/wpyd6xff5hiw5frwwg6pj3jqalpqv9yg-tasty-th-0.1.3.tar.gz.drv
  /nix/store/5s1xdvz2blnvx9bciafa3p09rzz8raja-haskell-tasty-th-0.1.3.drv
  /nix/store/5x725sjv76gcdjk2x7638yq8pwg1m41f-hlint-1.9.16.tar.gz.drv
  /nix/store/c97slpsvb9qvvh5acbczk489f5crm14l-charset-0.3.7.tar.gz.drv
  /nix/store/n0rfnwpyy1ls6gv1lq5lr7vqia2k8f9i-haskell-charset-0.3.7.drv
  /nix/store/7vgd33kf3cjkwiarimc7yany1vf2abx0-haskell-parsers-0.12.1.1.drv
  /nix/store/f88zg2883pbvlg3wa5yvj7q5dpkcg6r8-trifecta-1.5.1.1.tar.gz.drv
  /nix/store/cisq1by87m3qj95lgamnh2ajqp7y07sw-semigroupoids.cabal.drv
  /nix/store/gzhh4z7jf3qhicbwdpnrapkcsp8vpw7i-semigroupoids-4.2.tar.gz.drv
  /nix/store/f8r1y26nikl1832kiins35mc43bgd68d-haskell-semigroupoids-4.2.drv
  /nix/store/8pvf0nibzjc1j1cwgdbbsb79pd62b0sy-bifunctors-4.2.tar.gz.drv
  /nix/store/bv93rgas9fqk09p7aqpajx4q3lg3qyxi-haskell-bifunctors-4.2.drv
  /nix/store/l4rgrsgr75j2c1bidr66r7bcbig9hzhn-prelude-extras-0.4.tar.gz.drv
  /nix/store/gxf436wn9raj2a160qkmb858ikv2r087-haskell-prelude-extras-0.4.drv
  /nix/store/8g894z3a75k28dfj9ii0hxzcxnrvxnnh-profunctors-4.3.2.tar.gz.drv
  /nix/store/s4r61pkr3f8007bs01s9msj4lsy50gi7-profunctors.cabal.drv
  /nix/store/h39q8n7plg1a0k656vhsn0vghziibr3k-haskell-profunctors-4.3.2.drv
  /nix/store/q9k8xmw59lf185dfkyzqbqj47rg8pi6k-free-4.10.0.1.tar.gz.drv
  /nix/store/igvb5q3w5r33w83b12cmy058hhg6z1x5-haskell-free-4.10.0.1.drv
  /nix/store/n4sx1wygq0sz1m016fc8x4vkkn7lfw5g-keys-3.10.1.tar.gz.drv
  /nix/store/g3dba1vhckixfcxaznqvg5vrxk0sd3vj-haskell-keys-3.10.1.drv
  /nix/store/9nxajgidj9fywjahjyyg9zg45ab1sw2w-adjunctions-4.2.tar.gz.drv
  /nix/store/b2fmnw6dz24vd067m84lwz969qf8lpa8-haskell-adjunctions-4.2.drv
  /nix/store/bb6q2qg2c12rgk5qgm90m93qh4h4m0xn-kan-extensions-4.2.1.tar.gz.drv
  /nix/store/gncdv83hsz3g07danwfvzy7dix0cl3jb-haskell-kan-extensions-4.2.1.drv
  /nix/store/gsbzi5vi79jkx0fk42ggd8sg0xdyrkxy-pointed-4.2.tar.gz.drv
  /nix/store/h1xgq3a62bnkmxgbbi4f90h0z5610gj6-haskell-pointed-4.2.drv
  /nix/store/mzdqlc6n6v7pb8c1xg1y4i75g4l2zww0-fingertree-0.1.0.0.tar.gz.drv
  /nix/store/ybrvkq26w1i7ccbm6p403vif8dyf6c13-haskell-fingertree-0.1.0.0.drv
  /nix/store/gkdh390k3hj1irlnq3imrl19ygsnjbrg-haskell-reducers-3.10.3.drv
  /nix/store/am70x6q33001my3crzn8bi1wcz02ia2z-haskell-src-exts-1.16.0.1.tar.gz.drv
  /nix/store/9ihqy18kkhalxkr8rf495psrq2i8h9wd-cpphs-1.18.8.tar.gz.drv
  /nix/store/k798bjc200skpmy6fdmjqz2fbpbjs4as-haskell-cpphs-1.18.8.drv
  /nix/store/aimqzvjbxyf9jkjpxd6f7b29hnwmw3jv-happy.cabal.drv
  /nix/store/dbl5vybafla55j2cl7dwz4cqyp1ahmh3-happy-1.19.5.tar.gz.drv
  /nix/store/rc8vm7yh8zs7nsd7wpdk9kwli8jzib2n-happy-1.19.5.drv
  /nix/store/si5qyg8s5w2jkcfadbk40nv39k14lmcy-haskell-haskell-src-exts-1.16.0.1.drv
  /nix/store/vhpg7hxcnqpr5j4l570zsadkvf6mwnlp-test-framework-th-0.2.4.tar.gz.drv
  /nix/store/94vgdg3jy90zjwknvwizrz872jd29xkr-haskell-test-framework-th-0.2.4.drv
  /nix/store/sb7yb2g7z5slnp72klkdlqv8pygig4l2-uniplate-1.6.12.tar.gz.drv
  /nix/store/8a00fn4kqccfmms82fhjckad2ilwcaqa-haskell-uniplate-1.6.12.drv
  /nix/store/f2yqjnwnj1n6k9vz3axiran6d4x1hzm7-cmdargs-0.10.12.tar.gz.drv
  /nix/store/r8psl3vim29kfkgnvlijax3xmqg3h6wk-cmdargs.cabal.drv
  /nix/store/g0gg4frr15l5d5v1a8kbsdd2rfcvhq81-haskell-cmdargs-0.10.12.drv
  /nix/store/lhh1jcrymbrfllaxwx1mvxmwmxc0aaq6-haskell-hscolour-1.20.3.drv
  /nix/store/v1hywchb303zk3q3vhpsjd7vw69ckjnd-extra-1.0.1.tar.gz.drv
  /nix/store/ym645fzikrihndbwpxd81m4nqzk159zj-haskell-extra-1.0.1.drv
  /nix/store/d3idl0wi78mhgfvw7hq61swggw4qpx84-haskell-hlint-1.9.16.drv
  /nix/store/zg9c4xaivm5jp8zfdw2iwyi9jqc1mlw3-simple-reflect-0.3.2.tar.gz.drv
  /nix/store/ffq8lxx2yj5xx2rzrnrbxac92sh6hqs4-haskell-simple-reflect-0.3.2.drv
  /nix/store/mdf745m20r6c5h43da80pg551ij0jsgx-reflection-1.5.1.1.tar.gz.drv
  /nix/store/jdikif25sc1kqnr4zgrqzcdi031bh16a-haskell-reflection-1.5.1.1.drv
  /nix/store/ksam5h3qzmsk740v7knl55g09p2nxadx-lens-4.7.tar.gz.drv
  /nix/store/mxlgjk7y5fry5fsqy3yzphjskz187a9p-lens.cabal.drv
  /nix/store/aiwc93z3h3mgfms5rh753q0nnkasfz4x-parallel-3.2.0.6.tar.gz.drv
  /nix/store/nakgjmyyxly9xvgi20j4gx8n429yfw4l-haskell-parallel-3.2.0.6.drv
  /nix/store/jff4c56a41mqm8pl0ncj37sh2r8icmz9-haskell-lens-4.7.drv
  /nix/store/5y7xs8mbiydr6dkkfxna4bz6h6mwfl04-haskell-trifecta-1.5.1.1.drv
  /nix/store/667iiigx6rqc4spbxkav2yfdx376fz05-hook.drv
  /nix/store/dfyqdx13d0nnyyc33b6m57k0ylbp3j7q-entropy-0.3.5.tar.gz.drv
  /nix/store/6b8l273bwv1jx1y00nk2gzrpwzf55sgr-haskell-entropy-0.3.5.drv
  /nix/store/7jqncl610kdcvinsnm1mi9fn204kl233-hashtables-1.2.0.2.tar.gz.drv
  /nix/store/8zkp0izi1ymnldnwkknjm4cicakms62h-http-client-0.4.7.tar.gz.drv
  /nix/store/9rh4yq5fbf711hzg0vaqr4hcycisdcq2-mime-types-0.1.0.5.tar.gz.drv
  /nix/store/dj43ik32bbzq902lf42vz3krz03dfpzf-haskell-mime-types-0.1.0.5.drv
  /nix/store/s516q1spfzwjmmpc57ic1mbf1qrkg3ds-publicsuffixlist-0.1.tar.gz.drv
  /nix/store/8bhr9bf1v1crrj4h7wg0jg8q4m7ik8an-idna-0.3.0.tar.gz.drv
  /nix/store/7sq3zycscy976d3hvjk8zcfda2s50sad-stringprep-1.0.0.tar.gz.drv
  /nix/store/fw4634nbhsnhxycvv52lflldkzvv90kp-text-icu-0.7.0.1.tar.gz.drv
  /nix/store/8ya13ppbx3xc4d2jfbq37wn3z1c1gk0b-icu4c-53_1-src.tgz.drv
  /nix/store/zg8289h2rrr3j5yk4g8308y034amrlb9-hook.drv
  /nix/store/sf31x78z5l5j8pxx0fqfjwwamwbkj1zr-icu4c-53.1.drv
  /nix/store/958z7yl87897q99f07yaqic5c9pg4xmd-haskell-text-icu-0.7.0.1.drv
  /nix/store/lpqzdipp8ssafjfijcg92q9cv5505bhr-haskell-stringprep-1.0.0.drv
  /nix/store/v0zg2s6a3mdgl60rd5dfglrac5p7z0dx-haskell-idna-0.3.0.drv
  /nix/store/g8m5gmg34p7vpp70jkbxpccisivxgpag-haskell-publicsuffixlist-0.1.drv
  /nix/store/wjvssffvbcy8vwg311kiib4nddh8yjck-cookie-0.4.1.4.tar.gz.drv
  /nix/store/rw9yix97153dq1k845agmj31cphq7qjv-haskell-cookie-0.4.1.4.drv
  /nix/store/7k8bk4hylbfyxd43i7rmr1jhzil953y0-haskell-http-client-0.4.7.drv
  /nix/store/7qx8sjdjjmx95862aiyqalahavqfzirc-popt-1.16.tar.gz.drv
  /nix/store/b4bvpn8vnj0bia6z3vh5xaajrxl7njdx-git-2.1.4.tar.xz.drv
  /nix/store/jg1ddgmf2ibhmr31bhzdz3imzdf0rrqv-gettext-0.18.2.drv
  /nix/store/l4vy006xnrldzk22dzh5xs4s2z8wmpmy-cpio-2.11.tar.bz2.drv
  /nix/store/xyqwqgg3jkqn47pr88vc7877kwfzhjbv-patchutils-0.3.3.drv
  /nix/store/mb6dnd5sna3sj4bpxwqj92d998bva8lg-CVE-2014-9112.diff.drv
  /nix/store/skcfgm723vqii7slmhd6b7xiyw58fkwf-cpio-2.11.drv
  /nix/store/wka5kbq1zb16lwdr4mdsbs4wzc7hk12d-expat-2.1.0.drv
  /nix/store/8jp2jjlbklmg130p2xvqf599zrcczw0s-git-2.1.4.drv
  /nix/store/8w6idi0ib321nlspiaqzpjsmljimcypr-zip-archive-0.2.3.7.tar.gz.drv
  /nix/store/qh51cp23pj1l7m5kxnzv3ghamb4jy9n8-failure-0.2.0.3.tar.gz.drv
  /nix/store/970n9fh31wg7v4wr0xpj2ff2nh0slm2a-haskell-failure-0.2.0.3.drv
  /nix/store/md355cs78ca8x4b9dn342w2233sy085c-haskell-either-4.3.3.drv
  /nix/store/pq5xybz4gz4g1wyyy70pks8pwvjs83i8-errors-1.4.7.tar.gz.drv
  /nix/store/9h2c4q1s4aw50yg1r67nlm9y6mn1gcvg-haskell-errors-1.4.7.drv
  /nix/store/al7wbq8xzclqz5b8k2994k996ralar9x-connection-0.2.4.tar.gz.drv
  /nix/store/ayzyc4cb7y8xf70m6i2x07p1izynir3y-haskell-digest-0.0.1.2.drv
  /nix/store/g6hsg33q7lxffk5m6pv2wrb6c2fks49v-libnatspec-0.2.6.tar.bz2.drv
  /nix/store/xs4bk7m3p1l2w0w0g0cncklizs1ackdb-popt-1.16.drv
  /nix/store/c641cvyarax345fdvz7xr5jy84yf5i5g-libnatspec-0.2.6.drv
  /nix/store/zws42wnmi77aqvi2w5zx8iv7qbh7sv63-zip30.tgz.drv
  /nix/store/azq0xyjyjivnmwqck3snzck4daphhkl0-zip-3.0.drv
  /nix/store/imwaj2jbnj235s624qg3gxgbprw2a80x-x509-system-1.5.0.tar.gz.drv
  /nix/store/bqbk6kxb3bp89c584yg4ydcf9lq0qsfm-haskell-x509-system-1.5.0.drv
  /nix/store/bw0qvfw8j54zyv0nnwscsyzpc5kylxc8-configurator-0.3.0.0.tar.gz.drv
  /nix/store/c8rgy5hnycqj69bf3n71g8cak8ndrjis-hslogger-1.2.6.tar.gz.drv
  /nix/store/dhdrwa843gsyxkhccgprsa97fdf00rkg-haskell-hashtables-1.2.0.2.drv
  /nix/store/f5jiphw0axa2c2ya0q00rpavkswb26h7-cacert-20140715.pem.bz2.drv
  /nix/store/gs7srs8z1n6dva20aqkjinc0amgwxi7s-conduit-1.2.3.1.tar.gz.drv
  /nix/store/hhdpy1ar9nrhsyyil1c1zd8pligyhkhn-haskell-conduit-1.2.3.1.drv
  /nix/store/gq8nqclc8w545ljfaidml1ph0ydy8spp-cipher-aes-0.2.10.tar.gz.drv
  /nix/store/sl23rmav3y7f2kqfkds7smy1fdh4lg5w-haskell-cipher-aes-0.2.10.drv
  /nix/store/ivi560al700i7a2gjhxwxxnqzgzf5sii-haskell-tls-1.2.16.drv
  /nix/store/j9iwdqfdbfpgn1x0w1sm2pgins95n6f7-haskell-clay-0.10.drv
  /nix/store/mnxlzs3mf713d7hsa9jsc16v4iy7h8cs-socks-0.5.4.tar.gz.drv
  /nix/store/la2kk734f659r5wn5x5p9cinc5alvc0p-haskell-socks-0.5.4.drv
  /nix/store/jsyrpdrbqsq8fkbn1wm08n5izj7xw8ka-haskell-connection-0.2.4.drv
  /nix/store/jz925gcyippzz5d2qym2vkfi00fabc2i-haskell-configurator-0.3.0.0.drv
  /nix/store/k8v8npjxbwwiz7gdm75klr8kwj02vh2r-haskell-hslogger-1.2.6.drv
  /nix/store/hmqgc0brk913k91awmjmn0c405kkpm0p-pureMD5-2.1.2.1.tar.gz.drv
  /nix/store/qmc2xgrxrly60n8xcyq7p1rcs351x639-crypto-api-0.13.2.tar.gz.drv
  /nix/store/vm9g4k968cnzsnh0xis1bnsc26alm4c4-haskell-crypto-api-0.13.2.drv
  /nix/store/l5lpaygw3q2wyfk391p6r2fchxjh52iv-haskell-pureMD5-2.1.2.1.drv
  /nix/store/vm32y6pr699963jn1m2bg587kmww0v4c-http-conduit-2.1.5.tar.gz.drv
  /nix/store/r60gmbbrnz3hn94q5zq0l4klwyrwcsx7-http-client-tls-0.2.2.tar.gz.drv
  /nix/store/x0mrahx6i781nhp7v7l6waxpl7r9cw5l-haskell-http-client-tls-0.2.2.drv
  /nix/store/n8xip2rik18advkr11cwbmyg5v628glz-haskell-http-conduit-2.1.5.drv
  /nix/store/pwzam3mc5n56djsq9q8drwp1n9y2620b-haskell-SHA-1.6.4.1.drv
  /nix/store/x0wpfy6mbz02vk9g3ihkkl20k5d59hvq-random-shuffle-0.0.4.tar.gz.drv
  /nix/store/pxk67kprjd6qnwd14dg739ng2x02n4ac-haskell-random-shuffle-0.0.4.drv
  /nix/store/k3yi0srhpg54ndws1qiilslzhhhs0fhd-wai-middleware-static-0.6.0.1.tar.gz.drv
  /nix/store/rjlghin3z4hkp0i6wfzwzq1afhnzpqjn-haskell-wai-middleware-static-0.6.0.1.drv
  /nix/store/z5alxs17nw9ahqspm136nacv9fpffpl7-cacert-20140715.drv
  /nix/store/k663mmyq6hl8lzmnhaxhm9yypy4jipdk-aesonbson-7ac58f7.drv
  /nix/store/i6zryslf8wii7w9sjr2a28ksz3iwz411-data-binary-ieee754-0.4.4.tar.gz.drv
  /nix/store/svd365db2lk0p3wkk7g7n74fsi5l5z3m-haskell-data-binary-ieee754-0.4.4.drv
  /nix/store/szndrzxvm273ywbxs5mvly8xp6y2645p-bson-0.3.1.tar.gz.drv
  /nix/store/w6cnvq2m1xd8lcadag7jm0wy5486fg19-haskell-bson-0.3.1.drv
  /nix/store/sfp2ms7pfzp97g6hvz6wj9bmhwprlrlg-haskell-AesonBson-0.2.1.drv
  /nix/store/wnh1l9qsvnpbq5xg58jawa29zgdpi3yx-validation-0.4.3.tar.gz.drv
  /nix/store/v4ms2r3mca52piy0f1qllcr8svicqnmv-haskell-validation-0.4.3.drv
  /nix/store/lkqj7qkkifsby095xbyghk9dj7kiyc0q-mongoDB-2.0.3.tar.gz.drv
  /nix/store/wmwhin8q9hpg94r1jl7brrs6y7qw02am-haskell-mongoDB-2.0.3.drv
  /nix/store/xnf3g8k9g8zci7yvk6bmxv96v61w59vl-haskell-zip-archive-0.2.3.7.drv
  /nix/store/g8cnnlnf3j39wjlwipj3j7ivfyykn7w3-ghc-7.8.4.drv
building path(s) ‘/nix/store/3g2v18mb3kjbcad2c7azwhvqfz1521kl-cmake-2.8.12.2’
unpacking sources
unpacking source archive /nix/store/jvi8w1r4ym1n1lk4fwg97mngl56684gz-cmake-2.8.12.2.tar.gz
source root is cmake-2.8.12.2
patching sources
applying patch /nix/store/nkm6rvmsrj6hnnv8zhpjhic75yddzwcz-FindFreetype-2.5.patch
patching file Modules/FindFreetype.cmake
Hunk #2 succeeded at 66 (offset 3 lines).
Hunk #3 succeeded at 82 with fuzz 1 (offset 6 lines).
Hunk #4 succeeded at 120 (offset 9 lines).
configuring
configure flags: --prefix=/nix/store/3g2v18mb3kjbcad2c7azwhvqfz1521kl-cmake-2.8.12.2 --docdir=/share/doc/cmake-2.8.12.2 --mandir=/share/man --system-libs 
---------------------------------------------
CMake 2.8.12.2, Copyright 2000-2012 Kitware, Inc.
C compiler on this system is: gcc 
C++ compiler on this system is: g++ 
Makefile processor on this system is: make
g++ is GNU compiler
g++ has setenv
g++ has unsetenv
g++ does not have environ in stdlib.h
g++ has STL in std:: namespace
g++ has ANSI streams
g++ has streams in std:: namespace
g++ has sstream
g++ has operator!=(string, char*)
g++ has stl iterator_traits
g++ has standard template allocator
g++ has allocator<>::rebind<>
g++ does not have non-standard allocator<>::max_size argument
g++ has stl containers supporting allocator objects
g++ has header cstddef
g++ requires template friends to use <>
g++ supports member templates
g++ has standard template specialization syntax
g++ has argument dependent lookup
g++ does not have struct stat with st_mtim member
g++ has ios::binary openmode
g++ has ANSI for scoping
---------------------------------------------
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmStandardIncludes.cxx -o cmStandardIncludes.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmake.cxx -o cmake.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmakemain.cxx -o cmakemain.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmakewizard.cxx -o cmakewizard.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmCommandArgumentLexer.cxx -o cmCommandArgumentLexer.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmCommandArgumentParser.cxx -o cmCommandArgumentParser.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmCommandArgumentParserHelper.cxx -o cmCommandArgumentParserHelper.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmDefinitions.cxx -o cmDefinitions.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmDepends.cxx -o cmDepends.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmDependsC.cxx -o cmDependsC.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmDocumentationFormatter.cxx -o cmDocumentationFormatter.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmDocumentationFormatterText.cxx -o cmDocumentationFormatterText.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmPolicies.cxx -o cmPolicies.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmProperty.cxx -o cmProperty.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmPropertyMap.cxx -o cmPropertyMap.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmPropertyDefinition.cxx -o cmPropertyDefinition.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmPropertyDefinitionMap.cxx -o cmPropertyDefinitionMap.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmMakeDepend.cxx -o cmMakeDepend.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmMakefile.cxx -o cmMakefile.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmExportFileGenerator.cxx -o cmExportFileGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmExportInstallFileGenerator.cxx -o cmExportInstallFileGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmExportTryCompileFileGenerator.cxx -o cmExportTryCompileFileGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmExportSet.cxx -o cmExportSet.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmExportSetMap.cxx -o cmExportSetMap.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmInstallDirectoryGenerator.cxx -o cmInstallDirectoryGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmGeneratedFileStream.cxx -o cmGeneratedFileStream.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmGeneratorTarget.cxx -o cmGeneratorTarget.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmGeneratorExpressionDAGChecker.cxx -o cmGeneratorExpressionDAGChecker.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmGeneratorExpressionEvaluator.cxx -o cmGeneratorExpressionEvaluator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmGeneratorExpressionLexer.cxx -o cmGeneratorExpressionLexer.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmGeneratorExpressionParser.cxx -o cmGeneratorExpressionParser.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmGeneratorExpression.cxx -o cmGeneratorExpression.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmGlobalGenerator.cxx -o cmGlobalGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmLocalGenerator.cxx -o cmLocalGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmInstallGenerator.cxx -o cmInstallGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmInstallExportGenerator.cxx -o cmInstallExportGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmInstallFilesGenerator.cxx -o cmInstallFilesGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmInstallScriptGenerator.cxx -o cmInstallScriptGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmInstallTargetGenerator.cxx -o cmInstallTargetGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmScriptGenerator.cxx -o cmScriptGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmSourceFile.cxx -o cmSourceFile.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmSourceFileLocation.cxx -o cmSourceFileLocation.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmSystemTools.cxx -o cmSystemTools.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmTestGenerator.cxx -o cmTestGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmVersion.cxx -o cmVersion.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmFileTimeComparison.cxx -o cmFileTimeComparison.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmGlobalUnixMakefileGenerator3.cxx -o cmGlobalUnixMakefileGenerator3.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmLocalUnixMakefileGenerator3.cxx -o cmLocalUnixMakefileGenerator3.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmMakefileExecutableTargetGenerator.cxx -o cmMakefileExecutableTargetGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmMakefileLibraryTargetGenerator.cxx -o cmMakefileLibraryTargetGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmMakefileTargetGenerator.cxx -o cmMakefileTargetGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmMakefileUtilityTargetGenerator.cxx -o cmMakefileUtilityTargetGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmOSXBundleGenerator.cxx -o cmOSXBundleGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmNewLineStyle.cxx -o cmNewLineStyle.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmBootstrapCommands1.cxx -o cmBootstrapCommands1.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmBootstrapCommands2.cxx -o cmBootstrapCommands2.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmCommands.cxx -o cmCommands.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmTarget.cxx -o cmTarget.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmTest.cxx -o cmTest.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmCustomCommand.cxx -o cmCustomCommand.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmCustomCommandGenerator.cxx -o cmCustomCommandGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmDocumentVariables.cxx -o cmDocumentVariables.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmCacheManager.cxx -o cmCacheManager.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmListFileCache.cxx -o cmListFileCache.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmComputeLinkDepends.cxx -o cmComputeLinkDepends.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmComputeLinkInformation.cxx -o cmComputeLinkInformation.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmOrderDirectories.cxx -o cmOrderDirectories.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmComputeTargetDepends.cxx -o cmComputeTargetDepends.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmComputeComponentGraph.cxx -o cmComputeComponentGraph.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmExprLexer.cxx -o cmExprLexer.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmExprParser.cxx -o cmExprParser.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmExprParserHelper.cxx -o cmExprParserHelper.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmGlobalNinjaGenerator.cxx -o cmGlobalNinjaGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmLocalNinjaGenerator.cxx -o cmLocalNinjaGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmNinjaTargetGenerator.cxx -o cmNinjaTargetGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmNinjaNormalTargetGenerator.cxx -o cmNinjaNormalTargetGenerator.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmNinjaUtilityTargetGenerator.cxx -o cmNinjaUtilityTargetGenerator.o
gcc -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/cmListFileLexer.c -o cmListFileLexer.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -DKWSYS_NAMESPACE=cmsys  -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/kwsys/Directory.cxx -o Directory.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -DKWSYS_NAMESPACE=cmsys  -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/kwsys/Glob.cxx -o Glob.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -DKWSYS_NAMESPACE=cmsys  -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/kwsys/RegularExpression.cxx -o RegularExpression.o
g++  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -DKWSYS_NAMESPACE=cmsys -DKWSYS_CXX_HAS_SETENV=1 -DKWSYS_CXX_HAS_UNSETENV=1 -DKWSYS_CXX_HAS_ENVIRON_IN_STDLIB_H=0 -DKWSYS_CXX_HAS_UTIMENSAT=0 -DKWSYS_CXX_HAS_UTIMES=0 -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/kwsys/SystemTools.cxx -o SystemTools.o
gcc -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -DKWSYS_NAMESPACE=cmsys  -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/kwsys/ProcessUNIX.c -o ProcessUNIX.o
gcc -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -DKWSYS_NAMESPACE=cmsys -DKWSYS_STRING_C -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/kwsys/String.c -o String.o
gcc -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -DKWSYS_NAMESPACE=cmsys  -c /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source/kwsys/System.c -o System.o
g++  -framework CoreFoundation  -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Source   -I/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk  cmStandardIncludes.o cmake.o cmakemain.o cmakewizard.o cmCommandArgumentLexer.o cmCommandArgumentParser.o cmCommandArgumentParserHelper.o cmDefinitions.o cmDepends.o cmDependsC.o cmDocumentationFormatter.o cmDocumentationFormatterText.o cmPolicies.o cmProperty.o cmPropertyMap.o cmPropertyDefinition.o cmPropertyDefinitionMap.o cmMakeDepend.o cmMakefile.o cmExportFileGenerator.o cmExportInstallFileGenerator.o cmExportTryCompileFileGenerator.o cmExportSet.o cmExportSetMap.o cmInstallDirectoryGenerator.o cmGeneratedFileStream.o cmGeneratorTarget.o cmGeneratorExpressionDAGChecker.o cmGeneratorExpressionEvaluator.o cmGeneratorExpressionLexer.o cmGeneratorExpressionParser.o cmGeneratorExpression.o cmGlobalGenerator.o cmLocalGenerator.o cmInstallGenerator.o cmInstallExportGenerator.o cmInstallFilesGenerator.o cmInstallScriptGenerator.o cmInstallTargetGenerator.o cmScriptGenerator.o cmSourceFile.o cmSourceFileLocation.o cmSystemTools.o cmTestGenerator.o cmVersion.o cmFileTimeComparison.o cmGlobalUnixMakefileGenerator3.o cmLocalUnixMakefileGenerator3.o cmMakefileExecutableTargetGenerator.o cmMakefileLibraryTargetGenerator.o cmMakefileTargetGenerator.o cmMakefileUtilityTargetGenerator.o cmOSXBundleGenerator.o cmNewLineStyle.o cmBootstrapCommands1.o cmBootstrapCommands2.o cmCommands.o cmTarget.o cmTest.o cmCustomCommand.o cmCustomCommandGenerator.o cmDocumentVariables.o cmCacheManager.o cmListFileCache.o cmComputeLinkDepends.o cmComputeLinkInformation.o cmOrderDirectories.o cmComputeTargetDepends.o cmComputeComponentGraph.o cmExprLexer.o cmExprParser.o cmExprParserHelper.o cmGlobalNinjaGenerator.o cmLocalNinjaGenerator.o cmNinjaTargetGenerator.o cmNinjaNormalTargetGenerator.o cmNinjaUtilityTargetGenerator.o cmListFileLexer.o Directory.o Glob.o RegularExpression.o SystemTools.o ProcessUNIX.o String.o System.o -o cmake
loading initial cache file /private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk/InitialCacheFlags.cmake
-- The C compiler identification is Clang 6.0.0
-- The CXX compiler identification is Clang 6.0.0
CMake Error at Modules/Platform/Darwin.cmake:211 (message):
  CMAKE_OSX_DEPLOYMENT_TARGET is '10.9' but CMAKE_OSX_SYSROOT:

   ""

  is not set to a MacOSX SDK with a recognized version.  Either set
  CMAKE_OSX_SYSROOT to a valid SDK or set CMAKE_OSX_DEPLOYMENT_TARGET to
  empty.
Call Stack (most recent call first):
  Modules/CMakeSystemSpecificInformation.cmake:36 (include)
  CMakeLists.txt:14 (project)


-- Configuring incomplete, errors occurred!
See also "/private/var/folders/70/z_pll_k97_ndqt5q49t3h5140000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/CMakeFiles/CMakeOutput.log".
---------------------------------------------
Error when bootstrapping CMake:
Problem while running initial CMake
---------------------------------------------
builder for ‘/nix/store/x70ibdd16nr7nzswndi1niddbc670nqn-cmake-2.8.12.2.drv’ failed with exit code 11
cannot build derivation ‘/nix/store/9l94wsk5c9y5ynm3c298knm3460dy1dc-clang-3.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/dwmig6l19bhxlhq1mw2p8rqsrm92mrb2-libc++-3.4.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/kfvrgdpj3fjg8l3g5mxzlv5f0a28nr6k-clang-wrapper-3.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/2y8xb9h8f93w7k3788mzxhq6b0y87lg6-stdenv.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/2y8xb9h8f93w7k3788mzxhq6b0y87lg6-stdenv.drv’ failed
/Users/integration/.nix-profile/bin/nix-shell: failed to build all dependencies
make: *** [Setup] Error 2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6122
