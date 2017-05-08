From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: compiling with ghcjsHEAD produces huge amount of files.
Date: Mon, 08 May 2017 11:23:59 +0000
Message-ID: <25595.c299841460@nixpkgs.nixlore.dev>
In-Reply-To: <25595@nixpkgs.nixlore.dev>
References: <25595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25595#issuecomment-299841460
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So my initial estimation was wrong and there are 129 packages being built + 78 instances of ghcjs-0.2.020170323-with-packages. This ends up consuming ~ 1.7M inodes.

```
$ nix-collect-garbage -d --delete-old
$ nix-store --optimise

$ df -hi
Filesystem                 Inodes IUsed IFree IUse% Mounted on
/dev/mapper/vg-nixos--root   3.2M  282K  2.9M    9% /

$ nix-build -A frontend --argstr compiler ghcjsHEAD

these derivations will be built:
  /nix/store/rw1r49xlyn8vxcsiaabdhlksmvyy8jj0-Cabal-1.24.0.0.drv
  /nix/store/ahmsfj8n8xhp1cyq95jkc1i1sflx0g0n-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/nda73mv9cfi3njry80fcn5dpc91k3b3s-hscolour-1.24.1.drv
  /nix/store/ahkbs1swi4qb29k7fdpzqs2r1w2mpmyx-Cabal-1.24.0.0.drv
  /nix/store/rdb2aka9004f2xify8rpx5xn4iq5xzqv-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/2b5f4cbyavvy0353q0z4mzxvf78k704x-text-1.2.2.1.drv
  /nix/store/kgmscf7qr084gcpkq4sh7w4la1azgsl6-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/1d9rkilvnqvad1qabp52bbim9iav3kp3-hashable-1.2.4.0.drv
  /nix/store/90a2fd3k2mdizip71mbki4yz9zax2anq-integer-logarithms-1.0.1.drv
  /nix/store/qvs4hfkfawc19rwf8lhsi4fdikdw2jym-vector-0.11.0.0.drv
  /nix/store/2aqj513n1pclk43k4nq2djq8a3zdhjmv-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/15k7hb5qy0ww90i5lsc2rz1932a5y3v3-scientific-0.3.4.10.drv
  /nix/store/71p1fbqabxvjyh8n0fihzh4yb15qwvw6-dlist-0.8.0.2.drv
  /nix/store/3zjjjx4rrwzbl11z3fjnylw0kgbaqv14-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/diz8lff8glzas8lxvs1gnidig7kdpl5d-unordered-containers-0.2.7.2.drv
  /nix/store/1pn57r0kk07rw38k028xqqflk3iln2ja-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/g3dqn8wcwqz82vs1pphj4kd7q6ywz7vb-attoparsec-0.13.1.0.drv
  /nix/store/32v6ym2yrvgyp5qgn9skhk11xmw6nlk1-fail-4.9.0.0.drv
  /nix/store/55ppydir9bcp1srfc2jnl5cgk9kqyj34-transformers-compat-0.5.1.4.drv
  /nix/store/wwd20aglwanwwb0b4xsddqrakimyj68p-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/59b96lfbzfqf48zqj36wnyx7kknn3w4s-tagged-0.8.5.drv
  /nix/store/87yrslhjqikpfi8b0yl8pzsfda5fpn7w-old-locale-1.0.0.7.drv
  /nix/store/j0xlfpl69y2swdbjlw2r69qs2r1bkvp0-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/6j9hpnazcalqs037ig54qvlnrlj4bc2l-time-locale-compat-0.1.1.3.drv
  /nix/store/6mx3rq4wilbls33m90z50v27zwy6jv65-base-compat-0.9.3.drv
  /nix/store/lbzzrbxcb0yvsj1rhp9svdmcm2zylafc-random-1.1.drv
  /nix/store/sq163fvmsqg4an1xm5kv4c8sph97xifs-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/9nvpdr0dxq0naqwn7qx9hxmx282l7dh6-uuid-types-1.0.3.drv
  /nix/store/h7d2r8gwck0yzmvj3hxl5vzsa4kd3hgx-semigroups-0.18.2.drv
  /nix/store/rvkjg1ka6bd8gy5qg0516kci31dz5jr3-nats-1.1.1.drv
  /nix/store/m1347jgpg5ccci3s7rylv3wlsnl6azfl-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/w0rc62rj096vqhvr0f4j1dacs0zxdvgk-aeson-1.0.2.1.drv
  /nix/store/x15g6ciah9hs5ghczlkn4b8iaf343r8g-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/0748pjq0v6hqivnm45hr7gsdb02gb9l6-ghcjs-base-0.2.0.0.drv
  /nix/store/3xm0m4hv53slwy28fiwjr2v59zdmplcd-foundation-0.0.7.drv
  /nix/store/g2bic8h83615adwig2gqs32l0pp3y5x0-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/k0kc5ryk6nx7k4b78njkh8xf9qqasvic-memory-0.14.3.drv
  /nix/store/qp5f0azrw5iirj2sfb9gf47f0fggn5p1-hourglass-0.2.10.drv
  /nix/store/ghcdbgf9rgmq9qlgynsbmkak76rqcy6j-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/xw2kfb76l6mh8wsi9bnhr61xdvxnhhdq-asn1-types-0.3.2.drv
  /nix/store/0qxi31pw1xqk54pyy5dww1dr7xhf2n4r-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/m7b74wyf0chv3dy7v3zp4kr9d6mlhfmj-asn1-encoding-0.9.5.drv
  /nix/store/q6fskjyyns1mvchzx2xg46kkzzqjk54w-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/0gqzkfccbfa4jq9r8fm0ahfp8fmlxy9r-asn1-parse-0.9.4.drv
  /nix/store/0n8ykg1y4gqkkri0h8x2sngsa1cvlmwf-blaze-builder-0.4.0.2.drv
  /nix/store/5l663z8431cdq8rmfjqvss8fiibiknp4-mtl-2.2.2.drv
  /nix/store/0ncszbvjp3gv2rvra36jl9rl3rl38blc-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/nrvvkxz7xixk4sxjdkrxcm0qrdyc8irz-stm-2.4.4.1.drv
  /nix/store/mv1z65hs874c4l0gbgki2y1yb87czmkd-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/4s4cg210a11pvaq1pgipyp3f1nzwjvkg-async-2.1.1.drv
  /nix/store/iaqfr3dmw9jwqj54spmy96zl2fx8l0kv-scanner-0.2.drv
  /nix/store/x6d8jbhz8p7nvh6n22vhazkzxkfbxm74-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/jc082l1js6pl6qalicp3x4sj1ypfz5ms-transformers-base-0.4.4.drv
  /nix/store/lsybf4xq8kmglldfyvijavd95gxfc463-bytestring-lexing-0.5.0.2.drv
  /nix/store/mqfnj6gk6hhxk24sdx4qyp567wq1mjqa-network-2.6.3.1.drv
  /nix/store/nqr7chg7yzs0m26nkz3jjnvllnmclcjx-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/qwam400zqlrndjry5y438yx96cm52yfb-monad-control-1.0.1.0.drv
  /nix/store/m78mp09fxc480navaqva7nffs188hdzk-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/mw9h4fvw91qhjif7rgww1kzng9wpm2qv-resource-pool-0.2.3.2.drv
  /nix/store/159ggwwkqibnip32qs19ddbgfcwdpfr1-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/160hgk6p54nxin1wjk9aa71iyrb1xyp6-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/9fhn4pd8nz7xhw9l7i3ycdqc9s0cazs2-safe-0.3.14.drv
  /nix/store/kn5111xlk0rv0vmk2xll7h19c622ac03-unexceptionalio-0.3.0.drv
  /nix/store/knn4vjgy89zq0rwrigxf27qzy9lirnwg-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/1sw7zv39vgryh1vjgx99k42nx1h53da9-errors-2.1.3.drv
  /nix/store/1wbbq14aibhf993z64mbqji6iv4zqzf1-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/2lr4a2lj21yv74dlz72a74kwjl40yv35-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/2pafmp5yzwi06vfw5cg4xv5yh0q53mw6-cryptohash-md5-0.11.100.1.drv
  /nix/store/ic57c9lpz54qlhdh67iffpph8khy5vim-base64-bytestring-1.0.0.1.drv
  /nix/store/arxb3mjp1lhwhlf5kh8c1llq29ncla0k-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/q244f81mdc43iw182cm6cpws9qb9cl9j-cryptonite-0.21.drv
  /nix/store/fppfnvd2q5f8jljmfqzvxfz5839h2dp4-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/rzqxqx0g5y8nxsvn045zdwkq5p2wk3l4-pem-0.2.2.drv
  /nix/store/6xx03qr1hf7bbv8mqpniycnig7cx7q3b-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/8aypl58m6k666nqlqrhpwcj0b6zzl7dk-x509-1.6.5.drv
  /nix/store/2svld1hm1kvc83pcm8a598svsgkphifh-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/73inzaif82gl0vpc9r0ylqyybvma0ws3-entropy-0.3.7.drv
  /nix/store/a88vvq32zvipbm7rcqfvaz8mzqd3fjf4-cryptohash-sha1-0.11.100.1.drv
  /nix/store/q7v3vwvkai36hch949qkjkif2icy6fh5-network-info-0.2.0.8.drv
  /nix/store/wjac3jh1l813j5s4gjwnbhv52qyj44sb-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/2xnxvvbf461kzika9sjlax1g5kb85wl2-uuid-1.3.13.drv
  /nix/store/vzm12z739x6qklil97dsr75b5ja88b9k-exceptions-0.8.3.drv
  /nix/store/386k615apcla2dqj17a4qc3784hnv5gl-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/77ydkraxl6w0ghdjwhji1rjzymfcmrzj-void-0.7.2.drv
  /nix/store/7mk04df4c3nqhpp25w58fxz3cr1ias8v-prelude-extras-0.4.0.3.drv
  /nix/store/bqc12iyfdd17slch72k171jhm3qb4rn4-base-orphans-0.5.4.drv
  /nix/store/4sjd2knaqx7hxs6yiy90fq84qdg9g4vq-cabal-doctest-1.drv
  /nix/store/plrqh21ydxf8vyyk8dknyldyr6dlbsha-StateVar-1.1.0.4.drv
  /nix/store/p33n3w57v09az059ywwji5cvgp79s2cf-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/p19nk0a93jdiyak0i76bvzqalf9vf27r-contravariant-1.4.drv
  /nix/store/cn6v8m902570h9w2kns88flgdaa6hkix-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/zi51sc7dflaam51gsy79svgabp4w6q8k-distributive-0.5.2.drv
  /nix/store/zg66azkx8lxlq3nfpflgq2mr572r62nz-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/lsih4qgf8qvmlrbwbpymbsq1qhyb1357-comonad-5.0.1.drv
  /nix/store/yv5his3wgpamp16hkrghbvqapl32p4n2-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/nj3vaznjazkpr7kbhw2y5xvsh40bi70r-bifunctors-5.4.2.drv
  /nix/store/xxd47fn4841kckr8rh37z1zpwvhjlkdi-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/h9nxqzxsn7nhk4gd1ali92ik5g3g13cw-semigroupoids-5.1.drv
  /nix/store/kjia7a53rij014c386dyslzna9zqjcv3-profunctors-5.2.drv
  /nix/store/4vran9a4k1sy4jb47wdha1k7c2w186qr-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/g65limz9jvk7pjvr6j71025k2db46x04-free-4.12.4.drv
  /nix/store/isa5kqg3cqaf5rpay05pdqwzl71dgpq3-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/wz1kif9r6d11087hbndq8gfb5mmdclly-adjunctions-4.3.drv
  /nix/store/cv7l3rhydzw46d7g7r1zai08ascdq493-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/3j8i9wn9nbp6haq4iqzjx3gfmd5nwkhc-kan-extensions-5.0.1.drv
  /nix/store/7fls1li3j9d1f6ag5nba4pa2040mwhjc-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/w5s3c8y6md08pjvhx5hw953yn6f91szm-parsec-3.1.11.drv
  /nix/store/6q0084jc5z1b8jvs7am4ch3hx4vrj270-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/cdwaq9ginwg0bz30cwcxkjrlm98hl5za-network-uri-2.6.1.0.drv
  /nix/store/shwdalpnhwszqlmgsxap6hx7y1jdsjdg-th-lift-0.7.7.drv
  /nix/store/x2j5nyqlh8ingsww3ybz9zpxjij2wqak-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/jg9gissvrvzzzkxbdlj8qcw3fw5n3cjw-th-lift-instances-0.1.11.drv
  /nix/store/l5ym8xyh002ddaibd4890qg1bwpgrpbd-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/6c1yws6j26vflqcgj17sjbx7z9z3wg3z-uri-bytestring-0.2.3.1.drv
  /nix/store/i08prajm3hmvsxr6lj49nshrzm0hlsqy-case-insensitive-1.2.0.8.drv
  /nix/store/x4pv9pnhsjsw48yysbqgp4rrq3v8ph7b-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/7askvkl2vcbbv4c8kyc5k0dss2w25pjr-http-types-0.9.1.drv
  /nix/store/4kgczsxy95zxkvxwyjig3sz45b84avd5-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/swxxz38w267xbjq4f5mnc6ksa9np9ha2-attoparsec-iso8601-1.0.0.0.drv
  /nix/store/w1rzwkqvyrzlhaqjsb2msa89jfhmrqlf-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/lvbry8narf3zxv5nkw48rhri96jv3swb-http-api-data-0.3.7.drv
  /nix/store/67ry2fnydz6c4j3r3h8kgm8riwvblic5-double-conversion-2.0.2.0.drv
  /nix/store/zzz8vxjzrlvsggcq15f6hjhx2czj7864-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/z3kf944ywy34i1aaav2glb951bal3z7c-bytestring-conversion-0.3.1.drv
  /nix/store/w15gy07hxmlmyvnxnbp6l7gd0n620iaa-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/3rqy39fra65aik8w73m9ihna5xz4z7ck-http-link-header-1.0.3.drv
  /nix/store/rca8aq01rpcmxf9q2igwszgh9gxqsc9q-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/47gj1dh9kmarxwbfnyhy6y6fv9dji4v3-vector-binary-instances-0.2.3.5.drv
  /nix/store/acddsmpy0hdji0lq33vgmn0ah8zqv68j-data-default-class-0.1.2.0.drv
  /nix/store/m4h074yy8ns1027frm2nysi0vry3h8if-x509-store-1.6.2.drv
  /nix/store/yyxjjzkm5nwq5q448hgj2w4ryia4ss4n-byteable-0.1.1.drv
  /nix/store/4c2fmkh83w19611qc5pay214jjwq6xls-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/4fm56b2jsd7yw16z8r9xzncvakx1f4rf-mmorph-1.0.9.drv
  /nix/store/9nmkyid4ndaafa244avnkq0100sv68ds-protolude-lifted-0.1.1.0.tar.gz.drv
  /nix/store/bdqmhq34yrcyfjgmxl21zkgh6jidaxsb-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/fn5lwsx4wyjcr6hgb325mzx362kdnd9l-protolude-0.1.10.drv
  /nix/store/wckgg8czxr4nm4p5r9q5k8hnn9abrzw1-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/6792cszpms74ay425vhmxgzhbqnahl85-constraints-0.9.1.drv
  /nix/store/7a5qmkxgx7bzy4pw5jygkmsf12752fwq-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/p34bj48pvbnh4cmwvkp6f0ccqxizzhwh-lifted-base-0.2.3.10.drv
  /nix/store/s245fs36in2dmgy6izv7y6nmq4zzphcw-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/shsmic03hkx85wmhqqz013fxl4fqyqg6-lifted-async-0.9.1.1.drv
  /nix/store/liw1drc3cdd541zn9g39zmcqsanb05my-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/4x5rdaw1cj8b3q69ak5hk36fwp49aaj1-protolude-lifted-0.1.1.0.drv
  /nix/store/bz0hcc2b7fxdh841pp3m3zwh88jp8xa2-cereal-0.5.4.0.drv
  /nix/store/5203wj2mry49lwy0k8sfq6bj1xx7lm1y-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/zlrf2qp0rf2982kc2ag2vdrasx89rzf4-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/54ly1j0npb01mygzrp09f1hbfdzivj93-cryptohash-0.11.9.drv
  /nix/store/h51f8py62jm165jbkhz92i9162wdzps8-zlib-0.6.1.2.drv
  /nix/store/5bg12fabnn9f6d61zydkxsqyjza1a9mx-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/6msbjzlfgdwg0d57vhs42kb4s9r10vlk-text-binary-0.2.1.1.drv
  /nix/store/ssffjv6nk7kgwqrcsk23kk55yq5n6dk8-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/5fky0ifssb6ckjsfwrcplj7nkg25jn65-binary-orphans-0.1.6.0.drv
  /nix/store/agrsy8bpz1ihsr36jzr6wnf12439d3qi-socks-0.5.5.drv
  /nix/store/b91i8i9862wa9xcjsnnfnzzhm4hvb2px-x509-validation-1.6.5.drv
  /nix/store/l3y6p3b70mbwjvpsrmpmwbhnvflz38gl-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/lxray5lq8ycc7k4a05gk924f36xsal3n-x509-system-1.6.4.drv
  /nix/store/alfn8avhfilvjg90pcpl3xwngfj9nk77-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/zbdzm5b62aff384c907b6d3lqxzwkfhg-tls-1.3.10.drv
  /nix/store/l89iy4qlyl49arffxi9gz8590qf8mqa3-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/5kxzpaxf4nifm0cj67im2dy8ll58wc3c-connection-0.2.8.drv
  /nix/store/d5rd8ghs3agdiwf3i1mv7i8s9yhlxq5k-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/a8q7x544qpsvgmh0rfhhwjwpkspb9djc-http-media-0.6.4.drv
  /nix/store/gqrjxlabkv92nxrxffbkwgkr8mrhfnxj-utf8-string-1.0.1.1.drv
  /nix/store/pw9dmr8hmz8386y40rrdyhcg7h9q51b6-vault-0.3.0.7.drv
  /nix/store/n7dknpdlyg938133mjzm31z03j4vynr6-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/v6x8pq1xlqdrcmq9d88s6bp84kba9z4k-string-conversions-0.4.0.1.drv
  /nix/store/5ni04fq1npbbr4havlq7sbpiffwmfpvd-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/bwkakap1q4mkr45q4p2c9qrhlrj4j56a-mime-types-0.1.0.7.drv
  /nix/store/8vbx8d6isbq0j4gfm745593qlk46fbdp-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/h32z8k5hrgplxryrx76ryys0k3lv7rgv-cookie-0.4.2.1.drv
  /nix/store/ys1gfmic28b9vbfygwir8wm5855016ag-streaming-commons-0.1.17.drv
  /nix/store/a7in59fs99amv76g3kv8m2sz0kkdq22m-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/5pld2m62fc24zdazj2v7allh5js91zwq-http-client-0.5.6.1.drv
  /nix/store/65lv9l5wh0bgd00ian5r55bacdnkxp5v-aeson-compat-0.3.6.drv
  /nix/store/67b3rg15c1rbns21dzhzr0bdzpkgs0mp-parallel-3.2.1.0.drv
  /nix/store/84ayx9vabiaf3va21raymd3il9cw5mj2-reflection-2.1.2.drv
  /nix/store/68cdh0wjkavsvkw5dsngn24jk4msnjg6-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/6bpv9dns36ligz37740lsvl6ss1gsm9q-base16-bytestring-0.1.1.6.drv
  /nix/store/6p0cxnkvvfzjlqfv5jd7jbiyskaagzhs-react-flux-1.2.3.drv
  /nix/store/anllzli6rw9058q986sq7il1iwp3qw36-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/bjp10x0rlyhssmj8bvb9r3xsa4zxn8c1-pointed-5.drv
  /nix/store/p4hq3lqsa1h0ppqqv10dhc0r90gsja44-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/cbzq936grim9wqqfwkqk97im60r7k6nr-keys-3.11.drv
  /nix/store/adkp50f0phns8h29bmdbw3n905mwxlcr-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/mgqhbacy78m7x4zxwcngnw2yg30c1bi3-vector-instances-3.4.drv
  /nix/store/r1v11qiwfk1pj7zf5gw8vcr2ajbdhzzj-iso8601-time-0.1.4.drv
  /nix/store/vil133fxpj46szccwgxlkd49mzgi17gz-deepseq-generics-0.2.0.0.drv
  /nix/store/x056qly6jfams26fbcd9hlhzh4bkb3nq-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/ydxls3psr5s9fkmkngfgw2rzcar2pbim-http-client-tls-0.3.4.1.drv
  /nix/store/i6nqi0pl0bpyxlzafn0w1vwldcbbfl7h-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/8dbkg1yxmg0gc6x6g1q97hvxkmicfv7m-github-0.15.0.drv
  /nix/store/b85n6ylm679qj2kyjm8m2pgi52iz4k7b-servant-0.9.1.1.drv
  /nix/store/hgsh900ikip7nyx1016q2mqyrmzdp488-lens-4.15.1.drv
  /nix/store/i419832yrapgfm3cr99ipmn1qycinng6-hedis-0.9.8.drv
  /nix/store/i366hnx4fmw4cxixa9kkq2dbb2sw46hh-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/mhar2wk4y0j0cwrmnsdahl6nhhgfqqgd-uuid-aeson-0.1.0.0.drv
  /nix/store/vapmjkvlab5rc3d605avpihhc2nhnbj0-aeson-casing-0.1.0.5.drv
  /nix/store/z2plk2yj2sdnc1lgvrzlh0b0lccrqs3n-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/yxd0bz7wn8ad8gd05xfspi12d92bl6r6-servant-client-0.9.1.1.drv
  /nix/store/j3z5yqd4px7pmiynn9999lhiww10jaiq-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/86624v56afpr4x5i2sxbajs8sj98svfa-nix-pr-types-0.1.0.0.drv
  /nix/store/h1i85kwxpa8brilapn4v0jqc2l4rvy52-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/8cmibv2adkq7x3zinid5n046pf8a26pi-react-flux-servant-0.1.1.drv
  /nix/store/r17c6rx636ih5fbbid5l8b7is9h3fl0h-ghcjs-0.2.020170323-with-packages.drv
  /nix/store/jrk9sf6h1manv5344jl4spznf3i13mny-frontend-0.1.0.0.drv

$  df -hi
Filesystem                 Inodes IUsed IFree IUse% Mounted on
/dev/mapper/vg-nixos--root   3.2M  2.0M  1.2M   64% /
```
