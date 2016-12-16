From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: statically linked GHC libraries on darwin still depend on haskell libraries
Date: Fri, 16 Dec 2016 10:40:07 +0000
Message-ID: <21200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21200
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux:

```
$ nix-store -qR /nix/store/2f55fiad4ybm18clkwz2ar628vp2x83s-stack-1.3.0
/nix/store/m7a3k9cgci9mz114c8497f89w28c5dzn-glibc-2.24
/nix/store/3hz3n8x1lsdm3xz4xy0j1bzrrlka02gk-libyaml-0.1.7
/nix/store/9jwwgvd5cc2g3cyq3bwdcjb71znw9x05-zlib-1.2.8
/nix/store/3rgj4hgy23l3vfp1sfn9bwn3fn05vgzh-gcc-5.4.0-lib
/nix/store/w88qskb3jcvpfc7y2vzb87hx5680brwg-gmp-6.1.1
/nix/store/2f55fiad4ybm18clkwz2ar628vp2x83s-stack-1.3.0
```

Darwin:

```
$ nix-store -qR /nix/store/y9l7dc6bd0r1wf21qbfwzkdsbc0l0c2v-stack-1.3.0
/nix/store/9m5h3sigwabyr9a821vnaw9zwv5ls7gl-Libsystem-osx-10.11.6
/nix/store/ddjhfiqb2zqafsznw4ipbq9lz02yf964-bash-4.3-p46
/nix/store/1148bsdx708s78xpl5grkra05cigzqwq-libffi-3.2.1
/nix/store/4prh5805mv437z9y1jnjrx00qshgpkix-libc++abi-3.7.1
/nix/store/85i2j9ya564xm4qnzg58lyccsmn8d899-zlib-1.2.8
/nix/store/a0nin3wv4fm3jc9rprq1k569m3r5rxbl-ncurses-5.9
/nix/store/s8gw9wbmwvy5rbsz8plwkh99yik9pwmd-libc++-3.7.1
/nix/store/szkqjvcx3zvs1f7ssj2xlpbsmxsk30mf-zlib-1.2.8-dev
/nix/store/arvfhdmyvy9s7skpsacx85cq2jigpzmm-ncurses-5.9-man
/nix/store/ziqd39zgnsjblfzg6mcazjm1v7hx68a2-ncurses-5.9-dev
/nix/store/12ickjbl8rkfp6z2amkxvp9fld9fkcsq-llvm-3.7.1
/nix/store/fhjhmlcap6m2jflljrd9wdpcipb9d7ry-clang-3.7.1
/nix/store/5i5nky923zsngnvz2xvsgf13628m4zk6-pcre-8.39
/nix/store/sbklms5hlwqyjn2wr33qz0vcx671zhs5-libiconv-osx-10.11.6
/nix/store/nrnk6g621bhl1qr12w1d4adqky5v7x9c-gnugrep-2.25
/nix/store/3zf09m8ykc41pya4yw41q75vh5k26g73-binutils-2.27
/nix/store/fg2b6g0miy0sxn3nwnqbqxc37gixp6c8-binutils-2.27-dev
/nix/store/p0v80jz6saiyq5d1srrj2pac4hn88zk7-cctools-port-886
/nix/store/x4gxf1lh9gfd7qlih3izja2w11bhd0wy-cctools-binutils-darwin
/nix/store/xyblsjninr97nq7fq128x5msbgx3sljk-gmp-6.1.1
/nix/store/y6s43yxzrlgdwgj985dgkl0qmgdr7lcj-coreutils-8.25
/nix/store/82mpl5dz8zflwa022yaidqpx38yyak2v-clang-wrapper-3.7.1
/nix/store/b4xw568x40r2bpmb7cx8fs08ky1gf67w-perl-5.22.2
/nix/store/qw3mv1wfzg8pl4z8xhrh4cgqxig8gr4k-gmp-6.1.1-dev
/nix/store/xmhxj56bnmi35lpb7x0ykfn709hs3gfl-ghc-8.0.1-doc
/nix/store/7296lbnzj1sqzalg2kl5j6q7anyx6i2d-ghc-8.0.1
/nix/store/08qmf9hlxpdkibcx1a79hp9j3hpxvbib-unbounded-delays-0.1.0.9
/nix/store/2gkcnrnsj5299fvg9p1sgapcsxqy130b-text-1.2.2.1
/nix/store/0fcb00qza8h3ra21zizhamy4xrap2jq2-ansi-terminal-0.6.2.3
/nix/store/3168x24mmr3c3b1rxy2a12kiwabsma3d-xml-1.3.14
/nix/store/48hqk35wdwd3yjdbvawnwgcjdvc1jpkn-hostname-1.0
/nix/store/5cc35aqx849sczhr3ascnzfa4y09k5sy-mtl-2.2.1
/nix/store/fiwkn1gqykyczxs6kixcwn6fn63lbmds-ansi-wl-pprint-0.6.7.3
/nix/store/mn7gz7a5sqi09wdgyd3hz4pxsh8gk84h-regex-base-0.93.2
/nix/store/gnqcn9hybrlsfannygy1s80vb5q49xp7-regex-posix-0.95.2
/nix/store/l9l3ysf7d9r9bg6va75zb1q1hlz36bkk-random-1.1
/nix/store/rkil86rk9ry5mxhnib2i6z2ik2smgr2h-old-locale-1.0.0.7
/nix/store/5hdar32vyf3wxxbwrffprxk76kw5ijsh-test-framework-0.8.1.1
/nix/store/ywdm6pslnq2d8g19ymy7cfjim3dbdrp3-primitive-0.6.1.0
/nix/store/7h59wjm6lm3m01bm4s12838isivk27i0-tf-random-0.5
/nix/store/5clsycck5ah171s6qgr3kcnhk2ax5sdg-QuickCheck-2.8.2
/nix/store/ly34f3q59gx2l8dg6w9j3p40wyyvimqf-extensible-exceptions-0.1.1.4
/nix/store/yvsf20m35pqckl8jcj28yiai2zy7ym2d-test-framework-quickcheck2-0.3.0.3
/nix/store/a0x8q1swhzrkm3yg6vp4n78r9y49ssqx-vector-0.11.0.0
/nix/store/xwvwh9i5hdfn9mygzf5qwmjqsfjln6pz-th-lift-0.7.6
/nix/store/0blw3wr5abryj1km1fd1dpp13bd3xm2g-th-lift-instances-0.1.11
/nix/store/3ph129j5i0fc5arnka90c5286i5iy967-icu4c-57.1
/nix/store/n26kkbd83mccf1xs8qgv0pxvlhcjiby3-CF-osx-10.9.5
/nix/store/2iwhv7s9ss7c0pjr29q118rr8rrxpmdq-CF-osx-10.9.5-private
/nix/store/q3zchbqpcsppja0w0smdfq4sgnprmvlp-apple-framework-IOKit
/nix/store/650md7pg6czknia6rr61j024vd4wjqgy-apple-framework-Security
/nix/store/29hrp9yg9nqbl1kvkw8ccw087jz0rfbr-apple-framework-SystemConfiguration
/nix/store/inskk4q8s4vmim6x88jwg1fddpriscwl-MacOS_SDK-10.9
/nix/store/y4h178iwdv1iy6zgjlk74y72q2canl43-apple-lib-xpc
/nix/store/gzpkg6l2h4w83j0cx1xw593m0wyrf151-apple-framework-IOSurface
/nix/store/g95rdvr8bvmkbl0b26campg1n33hi69g-apple-framework-SecurityFoundation
/nix/store/3n7ymnbxa5aq9w6ak8sv08fs092gbkpz-apple-framework-CoreWLAN
/nix/store/7nqzil5ablarqiykmvlf269q85zsh365-apple-framework-IOBluetooth
/nix/store/z759dls8bzrxw6946qlgnryjwy2242ni-apple-framework-Accelerate
/nix/store/fhagyv797dkgv6hv80c8sya1l8pc9v8k-apple-framework-CoreGraphics
/nix/store/0ddsrrgcylv9nh6s9ppznr6qh94rmg1p-apple-framework-CoreText
/nix/store/jclxipp4mkpzwymnxmvp3897jm1l08w0-HUnit-1.3.1.2
/nix/store/8nx1fk1hnff7fcii1dlb3i3wj7aacwg1-hspec-expectations-0.7.2
/nix/store/chz4066g69fj7y6py2y7w38qkk9yhdda-setenv-0.1.1.3
/nix/store/ivq68apjv1ay391acq0wxq5s0nb1y1i7-stm-2.4.4.1
/nix/store/mfzm2f2w7a8617y4banigni65i90wsj6-test-framework-hunit-0.3.0.2
/nix/store/q9g6v634mc6yim0mkkbhc6zl6z2b8vmj-async-2.1.1
/nix/store/r54lndbjsrm2hd6x8ymgmwvlci2qj68a-quickcheck-io-0.1.4
/nix/store/svfy35limf74czsc094hzxpffd25wiyz-hspec-meta-2.2.1
/nix/store/0hwmln0wdcmqxql3bd1v0gfr4kd81z3g-hspec-discover-2.2.4
/nix/store/15lbkcsdrv2bxqz0qkj8vgkcv6frw0qf-quickcheck-unicode-1.0.0.1
/nix/store/194kalanyh3c8y6kf1x98yxxx11yrvii-libsecurity_pkcs12-osx-10.7.5
/nix/store/6sy5kqzrvyavjls80yam2icj8mqcdjf3-clock-0.7.2
/nix/store/k5f153979mrnn00f06zpymlpdbcsibvp-transformers-compat-0.5.1.4
/nix/store/78prj7g5rmciaj6cp6h1lmdq9gplckgm-optparse-applicative-0.13.0.0
/nix/store/9nqzm0wf1j7np8r2p0d6j7jg41dx23mn-tagged-0.8.5
/nix/store/s6h0zi18kkfy2s7092l3v1567cv6pz8y-parsec-3.1.11
/nix/store/rnnl0vmknhg4vk4g1av3fvdkw42r8i5x-regex-tdfa-1.2.2
/nix/store/6j5nlbdvr7xd1giq38cz83zzsn65rq5q-tasty-0.11.0.4
/nix/store/jgwdfcahrb3773dgj4n46v6xh1940904-tasty-hunit-0.9.2
/nix/store/ryb2y5vzqwbg0scb40fzcnizff5ndz38-pcre-8.39-bin
/nix/store/sn9wjcw7lw2i27ir9f71amf59f6l47q9-pcre-8.39-dev
/nix/store/misynd6xdmggc9b209hjp9qm1dvz159z-pcre-light-0.4.0.4
/nix/store/262jfpslywh1dhr8m9wrgzy8c4l5h6s0-tasty-quickcheck-0.8.4
/nix/store/y54hjrfwmn6f2zc4fkvqvb8gbspalq1x-OSXPrivateSDK-f4d52b60e86b496abfaffa119a7d299562d99783-src
/nix/store/ycsb7qzwh90skfr3rmkihpf3fiacx5kx-libsecurity_utilities-osx-10.7.5
/nix/store/2k7r3cads96rmpmq3ki8jdw4bjj29wxy-libsecurity_cdsa_utilities-osx-10.7.5
/nix/store/kxi327vyydvgb85ixkfg7bp0mr50cwba-libsecurity_cdsa_client-osx-10.7.5
/nix/store/rxb3x56qc1csm9fhmazlxac2mf14gl5b-libsecurity_cdsa_plugin-osx-10.7.5
/nix/store/28r5jrsqsyca446qn4wk9nqsfi4111qp-libsecurity_apple_cspdl-osx-10.7.5
/nix/store/4hw18f4c1ncmfr6074hnsnc5r2igih7q-exceptions-0.8.3
/nix/store/73ndxa5h7ksr0iag7ngk4x8id0r6xx2h-nanospec-0.2.1
/nix/store/95llvxk66m086rckr6ml85spgslc11iz-temporary-1.2.0.4
/nix/store/zal6kkpzb6r7visnj5gbnfs0x30s57wa-silently-1.2.5
/nix/store/gxwrcglmkmhcz9a9k1j7li4q4kvsqfp6-hspec-core-2.2.4
/nix/store/j4ga5xxlm04di3ps15wb089k65ysncvr-stringbuilder-0.5.0
/nix/store/pjrlymzqf1qk9ygrds86731q8fg2xv1n-hspec-2.2.4
/nix/store/nzkxbvy13py5wasvg32b12v92hmywfaa-generic-deriving-1.11.1
/nix/store/2mdjamqn444zafbqkjq4mvdrl3x4nn13-tasty-ant-xml-1.0.2
/nix/store/2pipdadp6k5jfdh3hycrd83hj116x76z-libsecurityd-osx-10.7.5
/nix/store/gpmaiz2zb8cxavdd73f82ap9zd1da8jg-hashable-1.2.4.0
/nix/store/nrilfncr0zm9a2figsz899678miyvwrr-logict-0.6.0.2
/nix/store/c5kjd80iwqy5jqmcxi6avkil91fbgjir-smallcheck-1.1.1
/nix/store/y61ld7m2mjq3jfw36z2f5pz5w18si19d-tasty-smallcheck-0.8.1
/nix/store/si3in6bbdx3p5b36nbsbb629iapddrmq-scientific-0.3.4.9
/nix/store/347ry9hy5k3jbc7p4z045gyadrjyc99i-attoparsec-0.13.1.0
/nix/store/3d67dl97bq2yawy61dkj7q26xzx4dzn9-apple-framework-GSS
/nix/store/44zdlpxp0lrx0rbjvsjwy6hjy9f3ix4a-libsecurity_apple_file_dl-osx-10.7.5
/nix/store/5b2yj7v5wb1s8hvps0ipgdyqw1z9g9dl-apple-framework-CFNetwork
/nix/store/5l6iiv9qj48xhiysx9714yvv7mnh7jqn-base-compat-0.9.1
/nix/store/65i14fp7bd985s7c7zpwqdpn3c68c8ms-apple-framework-Kerberos
/nix/store/igcc9aaq1sln7fzl1c4ym4gxmrz8plmm-polyparse-1.12
/nix/store/xrd1hk37b5id2hyjr8xn8clw4146psza-old-time-1.1.0.3
/nix/store/6d1h6f3va8653a8pqh0ybg43x9isda7v-cpphs-1.20.2
/nix/store/79kvjrc6aiwzr88iysg3a0lzjgn3rvyx-libsecurity_asn1-osx-10.7.5
/nix/store/hhf2xk6frmkj09vn7a82i0lpgff3apfl-apple-framework-CoreData
/nix/store/8bjc7l525k05nx8dhay09k7gk2p4mjww-apple-framework-PCSC
/nix/store/a7vm87z42mf4s22j6y40bylmvssz28xb-libsecurity_filedb-osx-10.7.5
/nix/store/bq9nya6ilz2wrpvbk8iw94r9kwj65n32-libsecurity_apple_x509_tp-osx-10.7.5
/nix/store/cxqm38g4chp0648h24gxla1y0pj15vp2-libsecurity_cdsa_utils-osx-10.7.5
/nix/store/f2vippjpzz4ff324kizz2ijp4n2rln9x-libsecurity_apple_csp-osx-10.7.5
/nix/store/hjwkzw60mncpjvp7iq4m8016yrnklpir-libsecurity_keychain-osx-10.7.5
/nix/store/l3y569lrqhibprr4mxzywzc76a7y6fjj-libsecurity_sd_cspdl-osx-10.7.5
/nix/store/mlip1b6ad49gnb4aix30856gwr0vkvyq-libsecurity_apple_x509_cl-osx-10.7.5
/nix/store/v22xwp6xcznlswnk6g3w2m9mk9hphdcf-libsecurity_cssm-osx-10.7.5
/nix/store/xwxvj035va9hc34xjm35akfqicv1yb1q-libsecurity_mds-osx-10.7.5
/nix/store/krnmg41ii4pdzz1ddgq6dfchs8ylhkxl-apple-framework-NetFS
/nix/store/nmkd976l43f3vmikbgaxn0s1zx6kca9n-apple-framework-CoreAudio
/nix/store/qm2p2rjyiqaxpl981d13ff15w8insnmc-apple-framework-OpenDirectory
/nix/store/r1n8brr4s24731khp95rrjg3dbl2r0lq-apple-framework-ServiceManagement
/nix/store/zzwcfdwz4111z84ypajbi3pfyvjs6lrx-apple-framework-DiskArbitration
/nix/store/gji2p6ah1cb9im5ska6ay585l3d5xlvl-apple-framework-CoreServices
/nix/store/r5wr20virxh1apnjwr61s83hzz5z4mkx-apple-framework-ImageIO
/nix/store/88rdiyg8y9sn2kz231gy6qc4qnlrsb6m-apple-framework-ApplicationServices
/nix/store/hqpjhpmslnc34hpjkpgdcm4szhdpbjb2-objc4-osx-10.11.6
/nix/store/zhi418sxl4sslymc8j7ihabiipbbnnil-apple-framework-Foundation
/nix/store/7b5qd8r1x52pbcpcqlvbq6z2pim0k37x-SecurityTool-55115
/nix/store/7j0m7yljvnpzl7bmj9faw5r122zs7p2c-transformers-base-0.4.4
/nix/store/s7fi75ggaj9imqlp40ydy3w1y9ba10dr-dlist-0.8.0.2
/nix/store/7lhs016npraf8zw1kj3b10f8wc6hbnpj-Glob-0.7.13
/nix/store/824xzd90aca7k16xs9dnqy06qdrwdv0g-syb-0.6
/nix/store/j1xzzv71haz1ns4gvkz85ypzk0dvz3x2-safe-0.3.10
/nix/store/vs6yki3srwk3cbvb4myam5mvblakr726-th-expand-syns-0.4.1.0
/nix/store/9f5vni0jrwmaiy1jzhxk4x9adf54k16b-th-reify-many-0.1.6
/nix/store/qq6s1pc6grjrchds6a1aywv8n5gw1j3s-monad-control-1.0.1.0
/nix/store/bzqrhgb9a9xqz6f4ygq5glm0avhszmk2-lifted-base-0.2.3.8
/nix/store/rhzgjl3440lkav77kaaqzabnxj8sj67l-mmorph-1.0.9
/nix/store/cainhi890qzfqzk3df0xqqphlywp9qy6-resourcet-1.1.8.1
/nix/store/fr4cmyyrlcqqzxqq7hwdipn9mvirg0v2-semigroups-0.18.2
/nix/store/hj4janaphadp78z1ns2q5mkkixk5rbr9-th-orphans-0.13.3
/nix/store/sd8l7j9jsgw1yhwbdiglh6zgff0hs7bd-haskell-src-exts-1.17.1
/nix/store/ix91phbz4sij385vax75nxdlchri4src-haskell-src-meta-0.6.0.14
/nix/store/jl9f35zwgbnil9b1kdzlnnbq4m027bsv-enclosed-exceptions-1.0.2
/nix/store/qbs62v9d8883blhl0kmf0hc4qd92ghip-ChasingBottoms-1.3.1.2
/nix/store/ljcjfv8r48w2cz3b7hbkggr7dnh639rk-unordered-containers-0.2.7.1
/nix/store/h997262xrj10pzpjm3s2377myzhvmrsd-quickcheck-instances-0.3.12
/nix/store/hll4kpc74xkpjjqnkhvd1h3j0wfcvl6s-hashable-time-0.2
/nix/store/p2ssikdidcs1g2k7r7qkqyhblymdrwrv-time-locale-compat-0.1.1.3
/nix/store/qgk0mwcn0vy2ccrvjnmf8qyzaaznzmic-base-orphans-0.5.4
/nix/store/sp27dz4x43xy3jqnb19jjik1rvxxsqfc-base16-bytestring-0.1.1.6
/nix/store/n1w2gdcdi8ivj7f13d2yxvdgcfb77jw6-aeson-1.0.2.1
/nix/store/q6mb9kl5m0x8y2xxp5ps7ygdf0ax3sv4-conduit-1.2.8
/nix/store/rnxwgzg6c9cqhz2v2lg1zs2wpnravpsq-libyaml-0.1.7
/nix/store/yi41pqqgvfp862z6kpni3kk2jr7xpc85-logging-facade-0.1.1
/nix/store/w62kzcj65p6bkz6npz8mgvjf462r3v8a-mockery-0.3.4
/nix/store/x8l3l11y9llzjqn87rb2n1by9kmgbkd3-aeson-qq-0.8.1
/nix/store/8sbjhq3k9ajijxidns92dq3x04pkasha-yaml-0.8.21.1
/nix/store/dfrfn1w53ml27314f3ky9i2scdrx2c51-hpack-0.15.0
/nix/store/y9l7dc6bd0r1wf21qbfwzkdsbc0l0c2v-stack-1.3.0
```

Can something be done about it? I didn't see any notes around stack and executable sharing on darwin.
 It's 2.7G that needs to be fetched for CI to build projects with stack.

cc @peti @copumpkin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21200
