From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Mon, 05 Aug 2019 11:02:22 +0000
Message-ID: <43795.c518189490@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-518189490
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I'm not sure your conclusion is correct. For me fetching everything from cache works:

I get this output for `--dry-run`:

Click to expand output
```
niklas@ares ~/src/haskell/static-haskell-nix (git)-[master] % NIX_PATH=nixpkgs=nixpkgs nix-env --dry-run --file survey/default.nix -iA haskellPackages.pandoc
(dry run; not doing anything)
installing 'pandoc-2.7.2'
these paths will be fetched (202.81 MiB download, 2285.03 MiB unpacked):
  /nix/store/0f5n27kw3vkdr06h1hg3frz34csyyjd0-split-0.2.3.3
  /nix/store/0f9gisr2gj9yl2jggwhb26sfpvcl3far-temporary-1.3
  /nix/store/1jfz2dikhi6y5yn33sfhq2bss3lk58dl-data-default-instances-old-locale-0.0.1
  /nix/store/1w42wph7ny047snlycsc5mn0l5kccw6p-data-default-0.7.1.1
  /nix/store/2jrdk5g7jcmdjzmlsq0yc2azp922afn6-transformers-compat-0.6.4
  /nix/store/2r5l8xjc4r611j0yp5r8ybr5m7jw34xx-exceptions-0.10.2
  /nix/store/2sm5ciw37wkmpsmnc6z0y5iy0hq9zswh-mime-types-0.1.0.9
  /nix/store/2vfyxk45jc4lsjn52z77mq50n2r2g1ki-unicode-transforms-0.3.5
  /nix/store/3b8aagrp3pb50xkabwgdlpl9zbxgi884-hslua-1.0.3
  /nix/store/3cpwc2l43aq9566fq5pgfwgi6y8h9cb6-primitive-0.6.4.0
  /nix/store/3l61lp0y9vyn8gbrznqzfdqmfgvipyhc-xml-1.3.14
  /nix/store/3w53safid2czdpynddbxlbwxgc5kcrlr-byteable-0.1.1
  /nix/store/4pjqaqbrhbcy6ya96fq2vn511fg944gf-th-abstraction-0.2.11.0
  /nix/store/4qfqq71lkym7x52xjlrhf04iyf9i9r96-Glob-0.9.3
  /nix/store/4ssm3bz53611rqqsjgxcxazjaajklm6k-SHA-1.6.4.4
  /nix/store/56nv9m8wshfbv142wzz4vn2jq7z9xgq0-hslua-module-text-0.2.1
  /nix/store/56w2i95364h08n56fq2s9ahwgq8zgl9x-colour-2.3.5
  /nix/store/58hqpbflsy7lrjq0xq9nyag6nir5z37v-fail-4.9.0.0
  /nix/store/5apmcv5xz8am03fz65aqjzdk4fplbkj9-skylighting-core-0.7.7
  /nix/store/5iw4nz3l7bv2h34f11y02a89d2ajj1ji-erf-2.0.0.0
  /nix/store/5lbmfr7810rsj8km8rd5yip4s8m2w5fs-hxt-unicode-9.0.2.4
  /nix/store/5w0siflaagmvfgmjbms3vsc51jg1gf75-random-1.1
  /nix/store/5x5sw3h0cjdmahiqgn5i4p0yhz8z7v4n-x509-system-1.6.6
  /nix/store/5yivg0j85am2hhfc7yh7qsmzdz6wpp39-dlist-0.8.0.6
  /nix/store/65mjv3390vbd99lhnq5swih0wwch8gqg-old-locale-1.0.0.7
  /nix/store/66ka47ghh90b4bmgv60xyw0x0fyqjv6s-hashable-1.2.7.0
  /nix/store/67z92wfmr4w3gj5lhnw653m0h4f66yjx-QuickCheck-2.12.6.1
  /nix/store/68rzzdg3anvngxwb57d8gp06jx7gzymn-skylighting-0.7.7
  /nix/store/6ih2n7bwyzhyvlmfj3afrcvnx1hpi4hh-regex-pcre-builtin-0.94.4.8.8.35
  /nix/store/7bf8sb1pxsija8ri84mhrji7cnbxrp4j-HsYAML-0.1.1.3
  /nix/store/7m1qp6ps2zgr29q5d03ha853yh5spkns-regex-base-0.93.2
  /nix/store/7xdq5hxspf5hl173b1vx1d7rsz4ylzd8-hourglass-0.2.12
  /nix/store/7z3z7jdbipc6blz52h3ksibyadkpa2yw-http-client-tls-0.3.5.3
  /nix/store/82iddlk2hzdvpz5jgc7vcms3rlm2qjc1-asn1-types-0.3.2
  /nix/store/864k604x5lm76ggaxr9rjm195lz8b3fp-cmark-gfm-0.1.8
  /nix/store/8l9wzgr85l459xfl5kgyxhl19a1zcn33-zlib-0.6.2
  /nix/store/8rj27a57yhczd2i0rk46v2zdp04d6c3f-blaze-html-0.9.1.1
  /nix/store/99015fr62bs6r3yx5g36mwma45y26xa8-safe-0.3.17
  /nix/store/9lf3d2bvvksngw7vx6nmhijnw3jpkybk-asn1-encoding-0.9.5
  /nix/store/9pjk3i4ywik0s06kmhnq5w122m0kpfas-base64-bytestring-1.0.0.2
  /nix/store/9r73vjz1wzfanihsb4zlqdh80p92zywv-tagged-0.8.6
  /nix/store/9rnj0b6rx0znjccfhgizy154jj5yqihc-texmath-0.11.2.2
  /nix/store/ak1lhc909wc7cdkiimr0kadd6svrdqac-lua-5.3.5
  /nix/store/apk1bahbgzfcxk874najmw307qgxkhdd-tls-1.4.1
  /nix/store/av9hx2lrqz2ilj5ivz52sk5d0zwr34f9-x509-validation-1.6.11
  /nix/store/bhn3349m5plrflz42vnirhcarckp5ybk-tagsoup-0.14.8
  /nix/store/cpxmln067kqs62fns3vyfbjqcr0008lc-attoparsec-0.13.2.2
  /nix/store/ddwp5xpb0jhjxbr6yw682wjf6vnhf7wv-ansi-terminal-0.8.2
  /nix/store/f4p15f8a6iw2r1s329msm7ij1hra88hl-utf8-string-1.0.1.1
  /nix/store/f538rqcg6715jg9fq412q8hpsasq9hb9-uuid-types-1.0.3
  /nix/store/f6mpkag4axg311c16kfiarc7yl5r2zcl-unordered-containers-0.2.9.0
  /nix/store/ff3qf0cbl9gmw18xlv0hjvbpxdx20s09-hxt-charproperties-9.2.0.1
  /nix/store/fsi3zwwm7sjn2i0ycfjbfmhnl24rp3j9-tf-random-0.5
  /nix/store/gmrhp1dldpxhjhsykd9xahvgpjg5bmb6-memory-0.14.18
  /nix/store/h385mf65azln9jyjzzbvlgx3l2in6hcj-data-default-class-0.1.2.0
  /nix/store/h6y5wg2hbswg5887v56lcmnxr305i9kj-pandoc-2.7.2-data
  /nix/store/hg4ivb822vzlqd941693gcl9gc2xd7z6-data-default-instances-dlist-0.0.1
  /nix/store/hi79y6wwckxsmrccg9ww7wcb1w5iwhxi-integer-logarithms-1.0.3
  /nix/store/hj29bzpkn6ha1x6kqyq51lc4dkg4j3sk-case-insensitive-1.2.0.11
  /nix/store/i44rw50j87p8fpplclhhh56pww85kqds-connection-0.2.8
  /nix/store/i4qp1jvkmj1nf4q31jzbwxbb4l6q36vp-blaze-markup-0.8.2.2
  /nix/store/iaa0i3sgx6c6a50hc2sa3xaa1hv3h849-zip-archive-0.4.1
  /nix/store/icay203n0r768h0qrx1g5y5qdkv7h06d-http-client-0.5.14
  /nix/store/iq193wz11xcvm6fyw6fmilz8n8fd058g-HTTP-4000.3.13
  /nix/store/isxi8k3izvsc1qal8zgccffyhqh1d7rh-pem-0.2.4
  /nix/store/ivl4560iqpcz7xk0ih6f33shs8ygdmwq-pandoc-2.7.2
  /nix/store/j12kakhxfbxjjv7sirh90ldccfzn9n6f-gmp-6.1.2-dev
  /nix/store/j1iaxw3yhryk4r7hg2apafm6cy599k3k-base-compat-0.10.5
  /nix/store/j3d60yzzs3vkmainx65ib5ri68s8w04h-socks-0.5.6
  /nix/store/jc1vp1dd0d33d4j1gld3n5lndhjdwia3-streaming-commons-0.2.1.0
  /nix/store/jl382s9a2j2xzwwb2vp554brk7plnxrj-doctemplates-0.2.2.1
  /nix/store/k188b5difp606bhkwm4zcaarjxs6c7fv-basement-0.0.10
  /nix/store/kppnfqd80zdikdhax1g27psxqpp5rxnl-digest-0.0.1.2
  /nix/store/l5nlfcql7qp2hyqdi6jvh4s4a3032a17-network-uri-2.6.1.0
  /nix/store/l676pylkwc1drgmb9pqqn56mkmracks6-bitarray-0.0.1.1
  /nix/store/l86a02fw1fvxzl8qsiqwypvcd7yw18d4-cmdargs-0.10.20
  /nix/store/lhazb0mb1f1f9743algpj9zwdn8d97r9-doctemplates-0.2.2.1-data
  /nix/store/nbcdxyh30c9abb6ls4aj1567filvn23m-x509-1.7.5
  /nix/store/ncrczcd1lmw8936y53v7ra2rdrslz01k-blaze-builder-0.4.1.0
  /nix/store/nj85as9ifv75g43ia1iqmaq5fsb8z42m-JuicyPixels-3.3.3
  /nix/store/q03ksqdpziqmcw8f8c5wpck7zwk0hld6-byteable-0.1.1-data
  /nix/store/q0gchfa2gfxgyxdwhgjrf0izir6mrxxp-hxt-regex-xmlschema-9.2.0.3
  /nix/store/qvr2zwwwqg3bvp9rn069pj6a9a1g3qpp-cookie-0.4.4
  /nix/store/rf577cb95cpb8fizcrpp1lgfp8i35ysy-http-types-0.12.3
  /nix/store/rkr2cfp5qkipj6cwvlqgvl6rzhs6jiyh-ghc-8.6.4-doc
  /nix/store/rqmawib2np6mcbkqp8jilgrilr64jh5f-network-2.8.0.1
  /nix/store/rrd8xagbkc215y28l7dwrijpc5fdli5w-asn1-parse-0.9.4
  /nix/store/s9gmhrsnakklldqlj3h2a7q2n4bkrvhg-colour-2.3.5-data
  /nix/store/scmw4cj7pa49xyivmmd9i7kn0wrj4z7a-aeson-pretty-0.8.7
  /nix/store/sdg1a8kdba4knmvayvfcxjvnd5pgwzrm-x509-store-1.6.7
  /nix/store/sn2ccrk3wilwybcg7r04rvdkspfzlrpi-scientific-0.3.6.2
  /nix/store/v5lw9170rw5s9vm69qsmd5ybns7yv2dj-ghc-8.6.4
  /nix/store/va5g129m085cy4yd9vlv086fhfcfj3jv-hxt-9.3.1.16
  /nix/store/vdy2yqkinvzvv6yj21mvslbr4iig07v4-time-locale-compat-0.1.1.5
  /nix/store/w2pg3s3x1ggmpfmi6msd1dkrjlr9rwk2-data-default-instances-containers-0.0.1
  /nix/store/wah4zij96k1m57bl70h1sxbma5bpmfbc-vector-0.12.0.3
  /nix/store/wd77bkv4b30rp16yh999whx5z2pympfp-pandoc-types-1.17.5.4
  /nix/store/wl08xzrapcf5a3csnlp8l6dhsw5dj2sg-async-2.2.1
  /nix/store/wqkcx9qmffshqfv2bpg25flf39sfma1n-cereal-0.5.8.0
  /nix/store/wvmw2b2wvzdfnh6mcm7kqj6wwl23r73i-cryptonite-0.25
  /nix/store/wvz8k2c8ypldwnvpvfx10iwk1212i34d-ipynb-0.1
  /nix/store/x7bs551793rw6wikdyc70anp6r7p7227-aeson-1.4.2.0
  /nix/store/xvfhws362rj8c5z100a9g5khy9vaj6pw-syb-0.7
  /nix/store/yz7y8kfz34g6w10anbrryjim7bv27qym-haddock-library-1.7.0
```
But when I do `nix-store -r /nix/store/ivl4560iqpcz7xk0ih6f33shs8ygdmwq-pandoc-2.7.2`, it downloads it all from the cache:

Click to expand output
```
niklas@ares ~/src/haskell/static-haskell-nix (git)-[master] % nix-store -r /nix/store/ivl4560iqpcz7xk0ih6f33shs8ygdmwq-pandoc-2.7.2
these paths will be fetched (202.81 MiB download, 2285.03 MiB unpacked):
  /nix/store/0f5n27kw3vkdr06h1hg3frz34csyyjd0-split-0.2.3.3
  /nix/store/0f9gisr2gj9yl2jggwhb26sfpvcl3far-temporary-1.3
  /nix/store/1jfz2dikhi6y5yn33sfhq2bss3lk58dl-data-default-instances-old-locale-0.0.1
  /nix/store/1w42wph7ny047snlycsc5mn0l5kccw6p-data-default-0.7.1.1
  /nix/store/2jrdk5g7jcmdjzmlsq0yc2azp922afn6-transformers-compat-0.6.4
  /nix/store/2r5l8xjc4r611j0yp5r8ybr5m7jw34xx-exceptions-0.10.2
  /nix/store/2sm5ciw37wkmpsmnc6z0y5iy0hq9zswh-mime-types-0.1.0.9
  /nix/store/2vfyxk45jc4lsjn52z77mq50n2r2g1ki-unicode-transforms-0.3.5
  /nix/store/3b8aagrp3pb50xkabwgdlpl9zbxgi884-hslua-1.0.3
  /nix/store/3cpwc2l43aq9566fq5pgfwgi6y8h9cb6-primitive-0.6.4.0
  /nix/store/3l61lp0y9vyn8gbrznqzfdqmfgvipyhc-xml-1.3.14
  /nix/store/3w53safid2czdpynddbxlbwxgc5kcrlr-byteable-0.1.1
  /nix/store/4pjqaqbrhbcy6ya96fq2vn511fg944gf-th-abstraction-0.2.11.0
  /nix/store/4qfqq71lkym7x52xjlrhf04iyf9i9r96-Glob-0.9.3
  /nix/store/4ssm3bz53611rqqsjgxcxazjaajklm6k-SHA-1.6.4.4
  /nix/store/56nv9m8wshfbv142wzz4vn2jq7z9xgq0-hslua-module-text-0.2.1
  /nix/store/56w2i95364h08n56fq2s9ahwgq8zgl9x-colour-2.3.5
  /nix/store/58hqpbflsy7lrjq0xq9nyag6nir5z37v-fail-4.9.0.0
  /nix/store/5apmcv5xz8am03fz65aqjzdk4fplbkj9-skylighting-core-0.7.7
  /nix/store/5iw4nz3l7bv2h34f11y02a89d2ajj1ji-erf-2.0.0.0
  /nix/store/5lbmfr7810rsj8km8rd5yip4s8m2w5fs-hxt-unicode-9.0.2.4
  /nix/store/5w0siflaagmvfgmjbms3vsc51jg1gf75-random-1.1
  /nix/store/5x5sw3h0cjdmahiqgn5i4p0yhz8z7v4n-x509-system-1.6.6
  /nix/store/5yivg0j85am2hhfc7yh7qsmzdz6wpp39-dlist-0.8.0.6
  /nix/store/65mjv3390vbd99lhnq5swih0wwch8gqg-old-locale-1.0.0.7
  /nix/store/66ka47ghh90b4bmgv60xyw0x0fyqjv6s-hashable-1.2.7.0
  /nix/store/67z92wfmr4w3gj5lhnw653m0h4f66yjx-QuickCheck-2.12.6.1
  /nix/store/68rzzdg3anvngxwb57d8gp06jx7gzymn-skylighting-0.7.7
  /nix/store/6ih2n7bwyzhyvlmfj3afrcvnx1hpi4hh-regex-pcre-builtin-0.94.4.8.8.35
  /nix/store/7bf8sb1pxsija8ri84mhrji7cnbxrp4j-HsYAML-0.1.1.3
  /nix/store/7m1qp6ps2zgr29q5d03ha853yh5spkns-regex-base-0.93.2
  /nix/store/7xdq5hxspf5hl173b1vx1d7rsz4ylzd8-hourglass-0.2.12
  /nix/store/7z3z7jdbipc6blz52h3ksibyadkpa2yw-http-client-tls-0.3.5.3
  /nix/store/82iddlk2hzdvpz5jgc7vcms3rlm2qjc1-asn1-types-0.3.2
  /nix/store/864k604x5lm76ggaxr9rjm195lz8b3fp-cmark-gfm-0.1.8
  /nix/store/8l9wzgr85l459xfl5kgyxhl19a1zcn33-zlib-0.6.2
  /nix/store/8rj27a57yhczd2i0rk46v2zdp04d6c3f-blaze-html-0.9.1.1
  /nix/store/99015fr62bs6r3yx5g36mwma45y26xa8-safe-0.3.17
  /nix/store/9lf3d2bvvksngw7vx6nmhijnw3jpkybk-asn1-encoding-0.9.5
  /nix/store/9pjk3i4ywik0s06kmhnq5w122m0kpfas-base64-bytestring-1.0.0.2
  /nix/store/9r73vjz1wzfanihsb4zlqdh80p92zywv-tagged-0.8.6
  /nix/store/9rnj0b6rx0znjccfhgizy154jj5yqihc-texmath-0.11.2.2
  /nix/store/ak1lhc909wc7cdkiimr0kadd6svrdqac-lua-5.3.5
  /nix/store/apk1bahbgzfcxk874najmw307qgxkhdd-tls-1.4.1
  /nix/store/av9hx2lrqz2ilj5ivz52sk5d0zwr34f9-x509-validation-1.6.11
  /nix/store/bhn3349m5plrflz42vnirhcarckp5ybk-tagsoup-0.14.8
  /nix/store/cpxmln067kqs62fns3vyfbjqcr0008lc-attoparsec-0.13.2.2
  /nix/store/ddwp5xpb0jhjxbr6yw682wjf6vnhf7wv-ansi-terminal-0.8.2
  /nix/store/f4p15f8a6iw2r1s329msm7ij1hra88hl-utf8-string-1.0.1.1
  /nix/store/f538rqcg6715jg9fq412q8hpsasq9hb9-uuid-types-1.0.3
  /nix/store/f6mpkag4axg311c16kfiarc7yl5r2zcl-unordered-containers-0.2.9.0
  /nix/store/ff3qf0cbl9gmw18xlv0hjvbpxdx20s09-hxt-charproperties-9.2.0.1
  /nix/store/fsi3zwwm7sjn2i0ycfjbfmhnl24rp3j9-tf-random-0.5
  /nix/store/gmrhp1dldpxhjhsykd9xahvgpjg5bmb6-memory-0.14.18
  /nix/store/h385mf65azln9jyjzzbvlgx3l2in6hcj-data-default-class-0.1.2.0
  /nix/store/h6y5wg2hbswg5887v56lcmnxr305i9kj-pandoc-2.7.2-data
  /nix/store/hg4ivb822vzlqd941693gcl9gc2xd7z6-data-default-instances-dlist-0.0.1
  /nix/store/hi79y6wwckxsmrccg9ww7wcb1w5iwhxi-integer-logarithms-1.0.3
  /nix/store/hj29bzpkn6ha1x6kqyq51lc4dkg4j3sk-case-insensitive-1.2.0.11
  /nix/store/i44rw50j87p8fpplclhhh56pww85kqds-connection-0.2.8
  /nix/store/i4qp1jvkmj1nf4q31jzbwxbb4l6q36vp-blaze-markup-0.8.2.2
  /nix/store/iaa0i3sgx6c6a50hc2sa3xaa1hv3h849-zip-archive-0.4.1
  /nix/store/icay203n0r768h0qrx1g5y5qdkv7h06d-http-client-0.5.14
  /nix/store/iq193wz11xcvm6fyw6fmilz8n8fd058g-HTTP-4000.3.13
  /nix/store/isxi8k3izvsc1qal8zgccffyhqh1d7rh-pem-0.2.4
  /nix/store/ivl4560iqpcz7xk0ih6f33shs8ygdmwq-pandoc-2.7.2
  /nix/store/j12kakhxfbxjjv7sirh90ldccfzn9n6f-gmp-6.1.2-dev
  /nix/store/j1iaxw3yhryk4r7hg2apafm6cy599k3k-base-compat-0.10.5
  /nix/store/j3d60yzzs3vkmainx65ib5ri68s8w04h-socks-0.5.6
  /nix/store/jc1vp1dd0d33d4j1gld3n5lndhjdwia3-streaming-commons-0.2.1.0
  /nix/store/jl382s9a2j2xzwwb2vp554brk7plnxrj-doctemplates-0.2.2.1
  /nix/store/k188b5difp606bhkwm4zcaarjxs6c7fv-basement-0.0.10
  /nix/store/kppnfqd80zdikdhax1g27psxqpp5rxnl-digest-0.0.1.2
  /nix/store/l5nlfcql7qp2hyqdi6jvh4s4a3032a17-network-uri-2.6.1.0
  /nix/store/l676pylkwc1drgmb9pqqn56mkmracks6-bitarray-0.0.1.1
  /nix/store/l86a02fw1fvxzl8qsiqwypvcd7yw18d4-cmdargs-0.10.20
  /nix/store/lhazb0mb1f1f9743algpj9zwdn8d97r9-doctemplates-0.2.2.1-data
  /nix/store/nbcdxyh30c9abb6ls4aj1567filvn23m-x509-1.7.5
  /nix/store/ncrczcd1lmw8936y53v7ra2rdrslz01k-blaze-builder-0.4.1.0
  /nix/store/nj85as9ifv75g43ia1iqmaq5fsb8z42m-JuicyPixels-3.3.3
  /nix/store/q03ksqdpziqmcw8f8c5wpck7zwk0hld6-byteable-0.1.1-data
  /nix/store/q0gchfa2gfxgyxdwhgjrf0izir6mrxxp-hxt-regex-xmlschema-9.2.0.3
  /nix/store/qvr2zwwwqg3bvp9rn069pj6a9a1g3qpp-cookie-0.4.4
  /nix/store/rf577cb95cpb8fizcrpp1lgfp8i35ysy-http-types-0.12.3
  /nix/store/rkr2cfp5qkipj6cwvlqgvl6rzhs6jiyh-ghc-8.6.4-doc
  /nix/store/rqmawib2np6mcbkqp8jilgrilr64jh5f-network-2.8.0.1
  /nix/store/rrd8xagbkc215y28l7dwrijpc5fdli5w-asn1-parse-0.9.4
  /nix/store/s9gmhrsnakklldqlj3h2a7q2n4bkrvhg-colour-2.3.5-data
  /nix/store/scmw4cj7pa49xyivmmd9i7kn0wrj4z7a-aeson-pretty-0.8.7
  /nix/store/sdg1a8kdba4knmvayvfcxjvnd5pgwzrm-x509-store-1.6.7
  /nix/store/sn2ccrk3wilwybcg7r04rvdkspfzlrpi-scientific-0.3.6.2
  /nix/store/v5lw9170rw5s9vm69qsmd5ybns7yv2dj-ghc-8.6.4
  /nix/store/va5g129m085cy4yd9vlv086fhfcfj3jv-hxt-9.3.1.16
  /nix/store/vdy2yqkinvzvv6yj21mvslbr4iig07v4-time-locale-compat-0.1.1.5
  /nix/store/w2pg3s3x1ggmpfmi6msd1dkrjlr9rwk2-data-default-instances-containers-0.0.1
  /nix/store/wah4zij96k1m57bl70h1sxbma5bpmfbc-vector-0.12.0.3
  /nix/store/wd77bkv4b30rp16yh999whx5z2pympfp-pandoc-types-1.17.5.4
  /nix/store/wl08xzrapcf5a3csnlp8l6dhsw5dj2sg-async-2.2.1
  /nix/store/wqkcx9qmffshqfv2bpg25flf39sfma1n-cereal-0.5.8.0
  /nix/store/wvmw2b2wvzdfnh6mcm7kqj6wwl23r73i-cryptonite-0.25
  /nix/store/wvz8k2c8ypldwnvpvfx10iwk1212i34d-ipynb-0.1
  /nix/store/x7bs551793rw6wikdyc70anp6r7p7227-aeson-1.4.2.0
  /nix/store/xvfhws362rj8c5z100a9g5khy9vaj6pw-syb-0.7
  /nix/store/yz7y8kfz34g6w10anbrryjim7bv27qym-haddock-library-1.7.0
copying path '/nix/store/h6y5wg2hbswg5887v56lcmnxr305i9kj-pandoc-2.7.2-data' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/q03ksqdpziqmcw8f8c5wpck7zwk0hld6-byteable-0.1.1-data' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/lhazb0mb1f1f9743algpj9zwdn8d97r9-doctemplates-0.2.2.1-data' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/rkr2cfp5qkipj6cwvlqgvl6rzhs6jiyh-ghc-8.6.4-doc' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/s9gmhrsnakklldqlj3h2a7q2n4bkrvhg-colour-2.3.5-data' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/58hqpbflsy7lrjq0xq9nyag6nir5z37v-fail-4.9.0.0' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/ak1lhc909wc7cdkiimr0kadd6svrdqac-lua-5.3.5' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/j12kakhxfbxjjv7sirh90ldccfzn9n6f-gmp-6.1.2-dev' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/v5lw9170rw5s9vm69qsmd5ybns7yv2dj-ghc-8.6.4' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/4ssm3bz53611rqqsjgxcxazjaajklm6k-SHA-1.6.4.4' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/7bf8sb1pxsija8ri84mhrji7cnbxrp4j-HsYAML-0.1.1.3' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/ncrczcd1lmw8936y53v7ra2rdrslz01k-blaze-builder-0.4.1.0' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/j1iaxw3yhryk4r7hg2apafm6cy599k3k-base-compat-0.10.5' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/k188b5difp606bhkwm4zcaarjxs6c7fv-basement-0.0.10' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/l676pylkwc1drgmb9pqqn56mkmracks6-bitarray-0.0.1.1' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/9pjk3i4ywik0s06kmhnq5w122m0kpfas-base64-bytestring-1.0.0.2' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/3w53safid2czdpynddbxlbwxgc5kcrlr-byteable-0.1.1' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/wqkcx9qmffshqfv2bpg25flf39sfma1n-cereal-0.5.8.0' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/864k604x5lm76ggaxr9rjm195lz8b3fp-cmark-gfm-0.1.8' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/i4qp1jvkmj1nf4q31jzbwxbb4l6q36vp-blaze-markup-0.8.2.2' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/l86a02fw1fvxzl8qsiqwypvcd7yw18d4-cmdargs-0.10.20' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/56w2i95364h08n56fq2s9ahwgq8zgl9x-colour-2.3.5' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/h385mf65azln9jyjzzbvlgx3l2in6hcj-data-default-class-0.1.2.0' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/kppnfqd80zdikdhax1g27psxqpp5rxnl-digest-0.0.1.2' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/qvr2zwwwqg3bvp9rn069pj6a9a1g3qpp-cookie-0.4.4' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/8rj27a57yhczd2i0rk46v2zdp04d6c3f-blaze-html-0.9.1.1' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/w2pg3s3x1ggmpfmi6msd1dkrjlr9rwk2-data-default-instances-containers-0.0.1' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/5yivg0j85am2hhfc7yh7qsmzdz6wpp39-dlist-0.8.0.6' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/ddwp5xpb0jhjxbr6yw682wjf6vnhf7wv-ansi-terminal-0.8.2' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/5iw4nz3l7bv2h34f11y02a89d2ajj1ji-erf-2.0.0.0' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/yz7y8kfz34g6w10anbrryjim7bv27qym-haddock-library-1.7.0' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/66ka47ghh90b4bmgv60xyw0x0fyqjv6s-hashable-1.2.7.0' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/7xdq5hxspf5hl173b1vx1d7rsz4ylzd8-hourglass-0.2.12' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/ff3qf0cbl9gmw18xlv0hjvbpxdx20s09-hxt-charproperties-9.2.0.1' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/hi79y6wwckxsmrccg9ww7wcb1w5iwhxi-integer-logarithms-1.0.3' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/wl08xzrapcf5a3csnlp8l6dhsw5dj2sg-async-2.2.1' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/hj29bzpkn6ha1x6kqyq51lc4dkg4j3sk-case-insensitive-1.2.0.11' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/gmrhp1dldpxhjhsykd9xahvgpjg5bmb6-memory-0.14.18' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/2sm5ciw37wkmpsmnc6z0y5iy0hq9zswh-mime-types-0.1.0.9' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/rqmawib2np6mcbkqp8jilgrilr64jh5f-network-2.8.0.1' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/rf577cb95cpb8fizcrpp1lgfp8i35ysy-http-types-0.12.3' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/q0gchfa2gfxgyxdwhgjrf0izir6mrxxp-hxt-regex-xmlschema-9.2.0.3' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/5lbmfr7810rsj8km8rd5yip4s8m2w5fs-hxt-unicode-9.0.2.4' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/l5nlfcql7qp2hyqdi6jvh4s4a3032a17-network-uri-2.6.1.0' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/82iddlk2hzdvpz5jgc7vcms3rlm2qjc1-asn1-types-0.3.2' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/wvmw2b2wvzdfnh6mcm7kqj6wwl23r73i-cryptonite-0.25' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/65mjv3390vbd99lhnq5swih0wwch8gqg-old-locale-1.0.0.7' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/isxi8k3izvsc1qal8zgccffyhqh1d7rh-pem-0.2.4' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/3cpwc2l43aq9566fq5pgfwgi6y8h9cb6-primitive-0.6.4.0' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/hg4ivb822vzlqd941693gcl9gc2xd7z6-data-default-instances-dlist-0.0.1' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/5w0siflaagmvfgmjbms3vsc51jg1gf75-random-1.1' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/iq193wz11xcvm6fyw6fmilz8n8fd058g-HTTP-4000.3.13' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/va5g129m085cy4yd9vlv086fhfcfj3jv-hxt-9.3.1.16' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/1jfz2dikhi6y5yn33sfhq2bss3lk58dl-data-default-instances-old-locale-0.0.1' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/9lf3d2bvvksngw7vx6nmhijnw3jpkybk-asn1-encoding-0.9.5' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/7m1qp6ps2zgr29q5d03ha853yh5spkns-regex-base-0.93.2' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/99015fr62bs6r3yx5g36mwma45y26xa8-safe-0.3.17' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/1w42wph7ny047snlycsc5mn0l5kccw6p-data-default-0.7.1.1' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/j3d60yzzs3vkmainx65ib5ri68s8w04h-socks-0.5.6' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/rrd8xagbkc215y28l7dwrijpc5fdli5w-asn1-parse-0.9.4' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/sn2ccrk3wilwybcg7r04rvdkspfzlrpi-scientific-0.3.6.2' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/6ih2n7bwyzhyvlmfj3afrcvnx1hpi4hh-regex-pcre-builtin-0.94.4.8.8.35' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/0f5n27kw3vkdr06h1hg3frz34csyyjd0-split-0.2.3.3' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/xvfhws362rj8c5z100a9g5khy9vaj6pw-syb-0.7' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/9r73vjz1wzfanihsb4zlqdh80p92zywv-tagged-0.8.6' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/bhn3349m5plrflz42vnirhcarckp5ybk-tagsoup-0.14.8' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/fsi3zwwm7sjn2i0ycfjbfmhnl24rp3j9-tf-random-0.5' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/4pjqaqbrhbcy6ya96fq2vn511fg944gf-th-abstraction-0.2.11.0' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/vdy2yqkinvzvv6yj21mvslbr4iig07v4-time-locale-compat-0.1.1.5' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/cpxmln067kqs62fns3vyfbjqcr0008lc-attoparsec-0.13.2.2' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/2jrdk5g7jcmdjzmlsq0yc2azp922afn6-transformers-compat-0.6.4' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/2vfyxk45jc4lsjn52z77mq50n2r2g1ki-unicode-transforms-0.3.5' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/f6mpkag4axg311c16kfiarc7yl5r2zcl-unordered-containers-0.2.9.0' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/f4p15f8a6iw2r1s329msm7ij1hra88hl-utf8-string-1.0.1.1' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/f538rqcg6715jg9fq412q8hpsasq9hb9-uuid-types-1.0.3' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/4qfqq71lkym7x52xjlrhf04iyf9i9r96-Glob-0.9.3' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/67z92wfmr4w3gj5lhnw653m0h4f66yjx-QuickCheck-2.12.6.1' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/2r5l8xjc4r611j0yp5r8ybr5m7jw34xx-exceptions-0.10.2' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/wah4zij96k1m57bl70h1sxbma5bpmfbc-vector-0.12.0.3' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/nbcdxyh30c9abb6ls4aj1567filvn23m-x509-1.7.5' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/3l61lp0y9vyn8gbrznqzfdqmfgvipyhc-xml-1.3.14' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/8l9wzgr85l459xfl5kgyxhl19a1zcn33-zlib-0.6.2' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/sdg1a8kdba4knmvayvfcxjvnd5pgwzrm-x509-store-1.6.7' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/iaa0i3sgx6c6a50hc2sa3xaa1hv3h849-zip-archive-0.4.1' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/jc1vp1dd0d33d4j1gld3n5lndhjdwia3-streaming-commons-0.2.1.0' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/3b8aagrp3pb50xkabwgdlpl9zbxgi884-hslua-1.0.3' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/0f9gisr2gj9yl2jggwhb26sfpvcl3far-temporary-1.3' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/5x5sw3h0cjdmahiqgn5i4p0yhz8z7v4n-x509-system-1.6.6' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/av9hx2lrqz2ilj5ivz52sk5d0zwr34f9-x509-validation-1.6.11' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/56nv9m8wshfbv142wzz4vn2jq7z9xgq0-hslua-module-text-0.2.1' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/icay203n0r768h0qrx1g5y5qdkv7h06d-http-client-0.5.14' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/apk1bahbgzfcxk874najmw307qgxkhdd-tls-1.4.1' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/nj85as9ifv75g43ia1iqmaq5fsb8z42m-JuicyPixels-3.3.3' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/x7bs551793rw6wikdyc70anp6r7p7227-aeson-1.4.2.0' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/i44rw50j87p8fpplclhhh56pww85kqds-connection-0.2.8' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/jl382s9a2j2xzwwb2vp554brk7plnxrj-doctemplates-0.2.2.1' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/wd77bkv4b30rp16yh999whx5z2pympfp-pandoc-types-1.17.5.4' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/wvz8k2c8ypldwnvpvfx10iwk1212i34d-ipynb-0.1' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/5apmcv5xz8am03fz65aqjzdk4fplbkj9-skylighting-core-0.7.7' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/scmw4cj7pa49xyivmmd9i7kn0wrj4z7a-aeson-pretty-0.8.7' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/7z3z7jdbipc6blz52h3ksibyadkpa2yw-http-client-tls-0.3.5.3' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/9rnj0b6rx0znjccfhgizy154jj5yqihc-texmath-0.11.2.2' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/68rzzdg3anvngxwb57d8gp06jx7gzymn-skylighting-0.7.7' from 'https://static-haskell-nix.cachix.org'...
copying path '/nix/store/ivl4560iqpcz7xk0ih6f33shs8ygdmwq-pandoc-2.7.2' from 'https://static-haskell-nix.cachix.org'...
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/ivl4560iqpcz7xk0ih6f33shs8ygdmwq-pandoc-2.7.2
```
Can you double-check it doesn't behave like this for you as well?

Maybe nix's output is incorrect/misleading somehow about what will be fetched and what won't.
