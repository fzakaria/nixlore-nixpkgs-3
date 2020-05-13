From: "alextremblay" <alextremblay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: builder for '/nix/store/dhgw6r3yyglkirlf2blq35bdphfvczz1-rofi-unwrapped-1.5.4.drv' failed with exit code 1
Date: Wed, 13 May 2020 14:19:44 +0000
Message-ID: <87741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87741
X-GitHub-Login: alextremblay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
building nixpkgs.rofi fails on Darwin with the following:
```
checking for cairo cairo-xcb... no
configure: error: Package requirements (cairo cairo-xcb) were not met:

No package 'cairo-xcb' found

...
builder for '/nix/store/c7mj39rvvwaf0xa1mna2dcmypmc7xr62-rofi-unwrapped-1.5.4.drv' failed with exit code 1
cannot build derivation '/nix/store/x895nssf0xkha4jfrrl444srmh9p4js6-rofi-1.5.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/x895nssf0xkha4jfrrl444srmh9p4js6-rofi-1.5.4.drv' failed
```
**To Reproduce**
`$ nix-env -iA nixpkgs.rofi`

**Expected behavior**
For rofi to compile and install successfully

**Screenshots**
N/A

**Additional context**
Build log
<pre>
❯ nix-env -iA nixpkgs.rofi
installing 'rofi-1.5.4'
these derivations will be built:
  /nix/store/dkx550606k305zd52xgjc93w860llzfi-libstartup-notification-0.12.drv
  /nix/store/c7mj39rvvwaf0xa1mna2dcmypmc7xr62-rofi-unwrapped-1.5.4.drv
  /nix/store/x895nssf0xkha4jfrrl444srmh9p4js6-rofi-1.5.4.drv
these paths will be fetched (180.14 MiB download, 948.78 MiB unpacked):
  /nix/store/00vd1sji4dw414gjdhag6zkcnkabqzff-xkeyboard-config-2.27
  /nix/store/0caanhnlhlwmy77gpc2san2py2jj2r1s-patch-2.7.6
  /nix/store/0np9zfyh5rq4kymr2ldqj5w2n82v1n30-stdenv-darwin
  /nix/store/10kx337q4rbp7m26wkali60jbfwfcvc1-gettext-0.20.1
  /nix/store/1c6iq80v28lhqc2gkbc290vm3h0j6qma-apple-framework-SystemConfiguration
  /nix/store/1kjzvlz9z9l5prvyj3j3kmhd1x5l8raz-cairo-1.16.0-dev
  /nix/store/1rw0jicf24gps812khx84j23p8dwz6pa-perl5.30.2-Test-Needs-0.002006
  /nix/store/21hif6wzw329hzlf3cyqnccfwzlvn8gv-gdbm-1.18.1
  /nix/store/276r47smjpmp5zmgx9bqvxksklq3vb97-graphite2-1.3.14
  /nix/store/2bylgccfrwbfydgbjpcl67w0k1zlb15j-bash-4.4-p23
  /nix/store/2jklblwig1qkgyq13sggkgragqmf2pvf-xorgproto-2019.1
  /nix/store/2nv6897s2gxa4qqbcc42zfh5ryw5bs9r-perl5.30.2-libwww-perl-6.43
  /nix/store/2vg0jywiqs4xq3gkf7j2b2kqc3w57y52-perl5.30.2-TermReadKey-2.38
  /nix/store/2ysl54vrpc5ydmf0hsmfa7c5187j533g-apple-framework-QuartzCore
  /nix/store/2z3wpsmb0dxxm18prm6x3bcgxpz9bk1k-xcb-util-wm-0.4.1-dev
  /nix/store/31amyjnq0dmj7d2zvr81ix5x4x3hfmaz-libxcb-1.13.1
  /nix/store/391l1id458rrcsyl87c330n9vcnpjamg-diffutils-3.7
  /nix/store/3brylg8cq4pynnchh5x6whi751czg32m-gdk-pixbuf-2.40.0
  /nix/store/3m81cwnzqykw21gn0qqjdnvszay6pa46-fontconfig-2.12.6-bin
  /nix/store/3mz3ck8vshv7pjlkmavgi7y397dwx81q-apple-framework-CoreVideo
  /nix/store/3r397hqqq37zqrdrqdnxp86a0k0wyida-gzip-1.10
  /nix/store/41rrr9hihbzpbnvj5y14dq9dzkp5l60c-cctools-binutils-darwin-927.0.2
  /nix/store/47zdg7pzqr0gzx78s7hqwnlv7bsg2rss-perl-5.30.2
  /nix/store/4cvw0zf77c93iksdls5zvwvd7gscqdwp-perl5.30.2-HTTP-Daemon-6.01
  /nix/store/4k8spf9ghyf0pp5lk4pyrz4nb5l5c069-librsvg-2.48.2-dev
  /nix/store/50glqb63hgy1ilqpwlhb7m8rgw10spaz-pcre2-10.34
  /nix/store/54g4m6y0ai4zj7vb4fha83yaxizf2pc0-perl5.30.2-HTTP-Date-6.05
  /nix/store/56yf5izlv1286d7fnidxndazrd43c4h8-gettext-0.20.1
  /nix/store/58zq975rzpla3i8d3xl4z21fyzql3nb9-libxkbcommon-0.10.0-dev
  /nix/store/5k3i85cwvfbvawv2whgrpyyji318qvha-coreutils-8.31
  /nix/store/5kiaa9z679bf9cs6v14029q5nfy2h8k8-llvm-7.1.0-lib
  /nix/store/5m81la883a4f0avahzwgv47j8m9m1v4a-fribidi-1.0.7
  /nix/store/5wlahs4vx3iwxngps3gfaydbafpdgf5i-clang-wrapper-7.1.0
  /nix/store/6147hmn6r14spx82pc2v621afr8w8d0a-cairo-1.16.0
  /nix/store/669p09a90d8r5bmzdzz6ybrd109j8cgs-perl5.30.2-CGI-4.45
  /nix/store/6ciivbivzfnbf2wdn5rv8kf9azi0qgbj-libkrb5-1.18
  /nix/store/6vnpj6vdm95f7m9fs435cc621r1nm4i8-ncurses-6.2-man
  /nix/store/76n0pz41m1sbjhbyans97s8cvaxlhdn1-curl-7.69.1
  /nix/store/7mgwmvfjhwzb5qdj7f9v2n29ma0l2wgm-gmp-6.2.0
  /nix/store/7nnz5glrzzxc0paz1z6mvrdigbzgx0y8-apple-framework-ImageIO
  /nix/store/7wn2y03mdzq303cn04lmhiav4fb5hqm1-perl5.30.2-Try-Tiny-0.30
  /nix/store/8976lghmxgn8xdlikzh5z5gncy3a3yiz-git-2.26.2
  /nix/store/89izga0fyixmzqy2sy7p0c6xln23x61k-libssh2-1.9.0
  /nix/store/8q9i9403ldrqf0jj9xzanmzr1hgvyw99-xz-5.2.5-dev
  /nix/store/8vir8hnjannd7bjks92vy3c92j9qx2wn-apple-framework-IOKit
  /nix/store/930pfxxbsgmsl8qinbq3zl8q0y6f2id6-ncurses-6.2
  /nix/store/96xjj5rivp9r2ld3h1pb7frz8q0qlh4n-libxml2-2.9.10
  /nix/store/96yr538f4dkjl3p7w5b5r2prrgfs3g3r-libkrb5-1.18
  /nix/store/9bvmpzipqayywh3h8rq1906nx2q1apig-apple-framework-CoreFoundation
  /nix/store/9gr0fl1w1wm0vqgd9jkxg05l59a0pwh4-bzip2-1.0.6.0.1
  /nix/store/9lppf7hxzfy91708484x1s4d2zzhyl9c-expat-2.2.8
  /nix/store/9miidzlbc9419n1xgiwhidk7kb4bjn37-compiler-rt-7.1.0-dev
  /nix/store/9n09ac5lvkidm5mqryhfpsmm819dhh2y-apple-framework-Foundation
  /nix/store/9vb0mdfnjyi8dq3cqfdrhzzwynkdicps-clang-7.1.0-lib
  /nix/store/a0a8zydfnx5dggpranxl2wp7sfa3wdgb-gnugrep-3.4
  /nix/store/a3azj9232d9j4nfqq91yxvqww7cd1vab-libpng-apng-1.6.37-dev
  /nix/store/a469ns9ib3r845gqy2zwgadaw4ff9gfd-libc++abi-7.1.0
  /nix/store/a47iivkrxn3q4qaf8wdyfq3jc0rvfcc0-pango-1.44.7-bin
  /nix/store/a4lyfalgf2xq66k66ry59fd4abmc6nhz-apple-lib-xpc
  /nix/store/a6n4gx8sl6ahb7yf6cy8mqmlwg33iz86-openssl-1.1.1g
  /nix/store/aax9j24s2l2b8r54k1m9wdjvdj7zvnia-zlib-1.2.11
  /nix/store/acbg69kw4nny06hw149xagm89fbqnig6-apple-framework-CoreMIDI
  /nix/store/ag62l25mlvmg2xyf3501q32pxkrkkhx0-apple-framework-CoreText
  /nix/store/asvani9q0pcy6ymmwv1m1nqzij87sncr-perl5.30.2-LWP-MediaTypes-6.04
  /nix/store/b3xhr4ypc0ffps7ybfs1qnpkq8lrb7f4-check-0.14.0
  /nix/store/b941znsbjaf48xasjsnac9lpmwci7ysk-apple-framework-IOBluetooth
  /nix/store/b9p0ikrc36xhlx25k1rxl5wibhgc92mm-libfido2-1.4.0
  /nix/store/b9ss12h4igyi5fld1k4cg6bxq108b1j6-glib-2.64.1
  /nix/store/bmkr4v4ba5k7khcr6zpwqlh6954qh1w1-apple-framework-Metal
  /nix/store/byaxv04562qsdnf265byv4rqcl44ldgg-perl5.30.2-HTML-TagCloud-0.38
  /nix/store/c8nyg6gwndzzbgcdsjx8nbsvxh6g2krx-libjpeg-turbo-2.0.4
  /nix/store/cb7bffl5jp31db3iqahl1bc922jbmgbk-libjpeg-turbo-2.0.4-dev
  /nix/store/cbvnjkw4pnahz9kramp3am4s9x8c58nq-apple-framework-CFNetwork
  /nix/store/ch9q8z0k0qdnpa2n09x90xg9jk71lma3-hidapi-0.9.0
  /nix/store/crnpg695f3q6wafy0bxx6g1mlbs2rvpz-apple-framework-Cocoa
  /nix/store/csj1w5mph3wa0przxs44minnv7ibscjd-libtool-2.4.6
  /nix/store/d0qk228va0pwxxmpm8587wyz2kk1y9kw-xz-5.2.5
  /nix/store/d1ldzcn5fp2j9g5038yc1l78fzg20bnz-librsvg-2.48.2
  /nix/store/d4s7cjijc3xjvgrlr2kw22n9h5x6w6pd-apple-framework-ServiceManagement
  /nix/store/d866b6y6r7zkhk8a1js57vjbrm72p1kh-llvm-7.1.0
  /nix/store/dad9vg3f0n4h5y82p3syqrxmflwn4vq5-gnutar-1.32
  /nix/store/dcs99c0m65zjqxpbsbxish34axaxfz29-pango-1.44.7-dev
  /nix/store/dwrywawg9vrmcixsmmmmnnmbxnybq7xv-libffi-3.3
  /nix/store/f8lmynp8jxng8fx5v97lbrrbr0d7azjf-xz-5.2.5-bin
  /nix/store/f900s4dbjgil8k3i3h67mm3q5mzq58vp-libtiff-4.1.0-dev
  /nix/store/fcn4cfpnv37m7fv1l4hrk0hfb9gjb78w-libX11-1.6.8
  /nix/store/fisk4j2i360fc8nq6zr77q685driaz0g-zlib-1.2.11-dev
  /nix/store/fmzli1rzziakvg535015r3vwvxczz78f-apple-framework-AudioToolbox
  /nix/store/fv5n6s84cmjp8ifklcgl5dyjalsigi6n-perl5.30.2-FCGI-ProcManager-0.28
  /nix/store/fy9cyh4l70dh384pxhqvmd173zcxfnch-apple-framework-OpenDirectory
  /nix/store/fzx925k0xbm1473s45il787jp8z31zfs-Security-osx-10.9.5
  /nix/store/g08scm1wk7l3ssh8ns111n76y56hppsy-apple-framework-AppKit
  /nix/store/g20yjbw0rmsqj1q3991xihfrkgdm6r4z-gnumake-4.2.1
  /nix/store/g84ccznffb91lj7a0wpcl7xfkgkyi71s-cctools-port
  /nix/store/gi2i0sdcr8p5lfddf3j7p66x0vkvkbhm-clang-7.1.0
  /nix/store/gic8cv8bc0kygnh9s0ni8iar25afybf1-perl5.30.2-HTML-Parser-3.72
  /nix/store/gmrzca37cjr3q960mdi5qn1wgnvags8i-hook
  /nix/store/gpjl24qmnnc1y1czv227ralywrvx57j9-configd-osx-10.8.5
  /nix/store/h79p4zcgsapvqjg66r4bj1j85qavrlav-perl5.30.2-Time-Local-1.30
  /nix/store/hn1ra1j522yc2sjshj9ns4b6vrqv3z59-freetype-2.10.1-dev
  /nix/store/hsygd6v2v2hxi9skvabjpzw87xbq8qc5-libXdmcp-1.1.3
  /nix/store/hy01sm6n595ingal0n3mzl4cvzvyky89-objc4-osx-10.12.6
  /nix/store/i7gg3yv6abvxr3990dd16s372mr16apy-curl-7.69.1
  /nix/store/iasmj0fgk1c7riydli8d7m8zcsb63xpm-flex-2.6.4
  /nix/store/icm7i6id9r5919csgq5526675zbfm07x-perl5.30.2-HTML-Tagset-3.20
  /nix/store/ihdpvi2ky58nlmj9dzlfp1bzf23ds0dp-libpng-apng-1.6.37
  /nix/store/il3shm0as5s7ps70hls231zb90sshlcr-hicolor-icon-theme-0.17
  /nix/store/ilwkq1ziq569d2hpd2dxk7r14cn42c9w-libffi-3.3-dev
  /nix/store/irbzih9lz0d7j3kxhivjjn52cmvbx16k-ncurses-6.2-dev
  /nix/store/j11510zfhcsxyfdj8ayhs93y99wj9h68-libiconv-osx-10.12.6
  /nix/store/jc2f867kfj2ncpkp2mhn2qgnrgxx3xkg-freetype-2.10.1
  /nix/store/jg3z0lw7gc3yz7kszjak1c0vs4jwcmx1-xcb-util-0.4.0
  /nix/store/jldshc9ghf8sj4bqfz9a9b5viwlpyb9g-harfbuzz-2.6.4
  /nix/store/jlgmxmqdpw1ifhv4f2kn316fvwgb464y-fontconfig-2.12.6
  /nix/store/jvfm1w3plrgb3d7z1ljqdv0hjzqpfr1z-libtool-2.4.6-lib
  /nix/store/k6j58qb133vh19d5mnajsjdms31vjwnz-apple-framework-ApplicationServices
  /nix/store/kd59zxbvxw7v2pwrs5h324gx45pq8cnv-perl5.30.2-URI-1.76
  /nix/store/kdr4m9s5y9b75an3gp6cbgqr3rc87zcd-libXau-1.0.9
  /nix/store/l3wn3a2215g75x6vzsa26cq28l47ykc7-perl5.30.2-HTTP-Cookies-6.08
  /nix/store/l620mzy7rnqmdbjbhr4hwirxid21a1vh-readline-6.3p08
  /nix/store/l6s2z3wz2lrimrc7wy0lbrmrxjw9d5fh-stdenv-darwin
  /nix/store/l80bzk2x7wb7vm2nk1qsflvvbjfkp82n-libedit-20191231-3.1
  /nix/store/lb0nfx95757a66lx0hqvn1h51nnapskd-perl5.30.2-TimeDate-2.31
  /nix/store/ljrvnzwz2zh698ia906f6nfnpm3jiv9m-libtiff-4.1.0
  /nix/store/lqdwd1kfpadxpzpsjk7vk3q5nw4bc302-apple-framework-CoreData
  /nix/store/lqmah4n2krs72p9l3angx3zdam679a46-apple-framework-NetFS
  /nix/store/ls6cb7ir2bvhwb4ys69h03y5wji96gip-fontconfig-2.12.6-lib
  /nix/store/lz1yra1j9738kqd40jpj42azjxnwvxbm-apple-framework-DiskArbitration
  /nix/store/mb0gvbxns5g40mhz5jynpslap5pgw1y3-apple-framework-Accelerate
  /nix/store/mbly6nl21bglwilr08bgasxj2kshvd8h-glib-2.64.1-bin
  /nix/store/mg8zm5dl7l414jhbg8s89fj5rx68a8hl-ed-1.16
  /nix/store/mjbd5k47sp9gp1lbhfxb7bq3csdvsihq-perl5.30.2-FCGI-0.79
  /nix/store/mnnqlnhr6kpa2c2fqgp84z527wg0wak3-adv_cmds-osx-10.5.8-locale
  /nix/store/mns8rnal03l8cwgcbb0bxf6hsvxwd5l2-binutils-2.31.1
  /nix/store/mp2xq5jg7xd6q75hwdgh9akvxvf86lya-compiler-rt-7.1.0
  /nix/store/mzqlqll8zdr2m7aqxncnqiyni707rdhl-perl5.30.2-Net-HTTP-6.19
  /nix/store/n81p8b4lbdcs37viwr7j1l92j8i3x02y-bzip2-1.0.6.0.1-bin
  /nix/store/nbdbzpj5f7rvz5pcn2rqqlglcfgl3lvn-libtiff-4.1.0-bin
  /nix/store/nlldrqzc1ksb2q802hg04w08aszc2xc2-apple-framework-SecurityFoundation
  /nix/store/pba9kynw116bh4lgpap0zp70q4zkh8lx-apple-framework-CoreServices
  /nix/store/phw5a9xfqynzy0g32ggplswka6p8cyai-pango-1.44.7
  /nix/store/piap64r73d8w8smd1yvsq5zk24v0y82p-openssl-1.1.1g
  /nix/store/qdgfrx1g2ks4zygvbfyb9wrxr3g42ir2-apple-framework-OpenCL
  /nix/store/qhinxv629h370dyza1hwdbw1nqzxl64y-apple-framework-Carbon
  /nix/store/qhqfhbwwskgqa3g6b89j65hz5pzd6v13-nghttp2-1.40.0-lib
  /nix/store/qm61b1a5f2vdib3svah3jws52k6zv0b3-perl5.30.2-CGI-Fast-2.15
  /nix/store/qxcmrkznl2d40siscf753h3cs7n3m2hz-libcbor-unstable-2019-07-25
  /nix/store/qzahyrgra7ig2gl2zvw8g8i2my8xi9nn-perl5.30.2-Encode-Locale-1.05
  /nix/store/r66f6lh5pfb47ag0s6cybw08by0w58qr-hook
  /nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev
  /nix/store/rb3xp4ivdcvf1kg78g0br3mqsadphlsx-autoconf-2.69
  /nix/store/rdcyycik0gnzg3xngj1kwknh5d1iqffc-glib-2.64.1-dev
  /nix/store/rkw7rc863y1flw89fnxwradjlxb3j9cg-apple-framework-IOSurface
  /nix/store/rparkly0nklnd865iv2i8c5ycd3jw3dk-perl5.30.2-Test-Fatal-0.014
  /nix/store/rqsmg261sv1h5jmdx8cfj7kahmwlgrrg-apple-framework-CoreImage
  /nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev
  /nix/store/rvvzbmw0wcdk0pqj5qbqwzacw3469i8a-swift-corefoundation
  /nix/store/rx2pq58h0ahkba1h37fk8p8frw194y9m-apple-framework-OpenGL
  /nix/store/s4a8sn2zyafkc4jw6bwf0dsp07nj9vc2-libjpeg-turbo-2.0.4-bin
  /nix/store/s7x93pmadgiv2xfvg31ds9nwl1yfrx0y-apple-framework-CoreAudio
  /nix/store/sbfh4wv9p3iidnbi12fjga0mdj40g56i-harfbuzz-2.6.4-dev
  /nix/store/sjrzp90d9vnir8vzwisglfh3gvicndy6-ICU-osx-10.10.5
  /nix/store/spravcdiwvb97s7hjza8wwi6sc0zcnl0-apple-framework-AudioUnit
  /nix/store/svsfy8kagqnlw4kd91vrriq9n8xk2h9i-apple-framework-Security
  /nix/store/v3i7xrwyzv7pkm00mzk25liwxx14rb18-nghttp2-1.40.0-lib
  /nix/store/v4kzvp1rzhii198k3a7p5lilgirz9sxc-pixman-0.38.4
  /nix/store/v907dc7cwj5zlfwrmbz0kavqfmz1rbbz-perl5.30.2-HTTP-Message-6.18
  /nix/store/vf1igvd6bbcch50winr219grkgnxgbgv-perl5.30.2-HTTP-Negotiate-6.01
  /nix/store/vgwccfp9r5nyn40sj0inc9b2balxlvwz-gnused-4.8
  /nix/store/vkn67qcgm09n5i8c1pac0cnnia9kyk1k-openssh-8.2p1
  /nix/store/vmagn024v0r2hd3aa7snss5jsfyqgd98-fontconfig-2.12.6-dev
  /nix/store/vz0qyw4pbdd5gk2jpns50fgnvagmsf4r-hook
  /nix/store/vz5c01i6rnb0va2fdh0q4v65xy3ww064-xcb-util-xrm-1.3
  /nix/store/w62g45ix1105fbz53r8v5k98bcpp3fn1-sqlite-3.31.1
  /nix/store/w6lrbacd9j0a05q4c9vxnsr9ib0hhhrd-xcb-util-wm-0.4.1
  /nix/store/wr4jv4r4jq5ig083szn8l01wivdyvk2p-perl5.30.2-File-Listing-6.04
  /nix/store/wria4qxya1ps4db0b9bz1yqmqfyzgpsf-expat-2.2.8-dev
  /nix/store/wrmixikb4dzqr1z7k2p7gyhq9x2nq43a-automake-1.16.2
  /nix/store/wsb84s9hv88dgmgqd1qrrbg9av2wxwxx-bison-3.5.4
  /nix/store/wz2iv5nx6x3mpk5739780xbxlybnlxyz-apple-framework-CoreGraphics
  /nix/store/x478p1y70vl19wpj040bdw5p9bhzp1gm-expand-response-params
  /nix/store/x55rr16bqw9ba9y0sbmxd2ddif9h9zd9-which-2.21
  /nix/store/xaxnirl61c5lzxd6mhhpbanmxn1x5mbk-libxkbcommon-0.10.0
  /nix/store/xbqp41nccgw5gaspxqm3y0zbw8hg20wy-findutils-4.7.0
  /nix/store/xbx83rw5ya4cfglk181gjniqmcgxylns-perl5.30.2-Test-RequiresInternet-0.05
  /nix/store/xfww6abn7qx11wzns3m9d2vrspcpsg0d-pcre-8.44
  /nix/store/xg8l3ifhrcxzagd11gnw4x2zxwb3hdqb-libxml2-2.9.10
  /nix/store/xj36m83wwx5rhx9129l7fh60nqf5chxy-perl5.30.2-WWW-RobotRules-6.02
  /nix/store/xzdylblwm83dbq59yzajsmq6jxckydhc-gawk-5.1.0
  /nix/store/y3nxd1pf62ab4ms23dwhpxscja8zjqyd-apple-framework-CoreWLAN
  /nix/store/y4f36sr2r7caybkds2j5qv9vwhhxh75m-lndir-1.0.3
  /nix/store/y6gzd1xhfqagrln5vdinyxfrdyv44krm-gnum4-1.4.18
  /nix/store/ylr8cdhc5c5zhsip29zjvdszqlyn918y-pkg-config-0.29.2
  /nix/store/ynjca2rq4czmfw7karf2qk38yfdjr033-libc++-7.1.0
  /nix/store/ynxxd541v6cbp9wyp4bd7wki15b0gmk7-bzip2-1.0.6.0.1-dev
  /nix/store/yp9ss5kfqshcar4n3k2a2pixsvlb4hcl-dejavu-fonts-minimal-2.37
  /nix/store/yra78h52pynlz89c5ssx3534a61mjyk9-Libsystem-osx-10.12.6
  /nix/store/yxcif0yzyavwkpk9krswvr76vbzmpiz8-perl5.30.2-IO-HTML-1.001
  /nix/store/yyxs57xrqydmg8zlkbqsmg2abwzx635z-libX11-1.6.8-dev
  /nix/store/z17008ng5gjxw4x81q47f5pw9bkf4msk-libssh2-1.9.0
  /nix/store/zb4r5fjhnir5qgfl9cmhh1w3hpql680d-gdk-pixbuf-2.40.0-dev
  /nix/store/zv0j3s2bq245vzqyi5cmqj1wzp0f893r-cctools-binutils-darwin-wrapper-927.0.2
  /nix/store/zxgfqss03xih1qy7ivmkpbbzxzzam514-python3-3.7.7
copying path '/nix/store/il3shm0as5s7ps70hls231zb90sshlcr-hicolor-icon-theme-0.17' from 'https://cache.nixos.org'...
copying path '/nix/store/yra78h52pynlz89c5ssx3534a61mjyk9-Libsystem-osx-10.12.6' from 'https://cache.nixos.org'...
copying path '/nix/store/fzx925k0xbm1473s45il787jp8z31zfs-Security-osx-10.9.5' from 'https://cache.nixos.org'...
copying path '/nix/store/mnnqlnhr6kpa2c2fqgp84z527wg0wak3-adv_cmds-osx-10.5.8-locale' from 'https://cache.nixos.org'...
copying path '/nix/store/cbvnjkw4pnahz9kramp3am4s9x8c58nq-apple-framework-CFNetwork' from 'https://cache.nixos.org'...
copying path '/nix/store/lqdwd1kfpadxpzpsjk7vk3q5nw4bc302-apple-framework-CoreData' from 'https://cache.nixos.org'...
copying path '/nix/store/9bvmpzipqayywh3h8rq1906nx2q1apig-apple-framework-CoreFoundation' from 'https://cache.nixos.org'...
copying path '/nix/store/rqsmg261sv1h5jmdx8cfj7kahmwlgrrg-apple-framework-CoreImage' from 'https://cache.nixos.org'...
copying path '/nix/store/acbg69kw4nny06hw149xagm89fbqnig6-apple-framework-CoreMIDI' from 'https://cache.nixos.org'...
copying path '/nix/store/8vir8hnjannd7bjks92vy3c92j9qx2wn-apple-framework-IOKit' from 'https://cache.nixos.org'...
copying path '/nix/store/bmkr4v4ba5k7khcr6zpwqlh6954qh1w1-apple-framework-Metal' from 'https://cache.nixos.org'...
copying path '/nix/store/s7x93pmadgiv2xfvg31ds9nwl1yfrx0y-apple-framework-CoreAudio' from 'https://cache.nixos.org'...
copying path '/nix/store/lz1yra1j9738kqd40jpj42azjxnwvxbm-apple-framework-DiskArbitration' from 'https://cache.nixos.org'...
copying path '/nix/store/fmzli1rzziakvg535015r3vwvxczz78f-apple-framework-AudioToolbox' from 'https://cache.nixos.org'...
copying path '/nix/store/b941znsbjaf48xasjsnac9lpmwci7ysk-apple-framework-IOBluetooth' from 'https://cache.nixos.org'...
copying path '/nix/store/lqmah4n2krs72p9l3angx3zdam679a46-apple-framework-NetFS' from 'https://cache.nixos.org'...
copying path '/nix/store/fy9cyh4l70dh384pxhqvmd173zcxfnch-apple-framework-OpenDirectory' from 'https://cache.nixos.org'...
copying path '/nix/store/rx2pq58h0ahkba1h37fk8p8frw194y9m-apple-framework-OpenGL' from 'https://cache.nixos.org'...
copying path '/nix/store/svsfy8kagqnlw4kd91vrriq9n8xk2h9i-apple-framework-Security' from 'https://cache.nixos.org'...
copying path '/nix/store/nlldrqzc1ksb2q802hg04w08aszc2xc2-apple-framework-SecurityFoundation' from 'https://cache.nixos.org'...
copying path '/nix/store/d4s7cjijc3xjvgrlr2kw22n9h5x6w6pd-apple-framework-ServiceManagement' from 'https://cache.nixos.org'...
copying path '/nix/store/y3nxd1pf62ab4ms23dwhpxscja8zjqyd-apple-framework-CoreWLAN' from 'https://cache.nixos.org'...
copying path '/nix/store/pba9kynw116bh4lgpap0zp70q4zkh8lx-apple-framework-CoreServices' from 'https://cache.nixos.org'...
copying path '/nix/store/mb0gvbxns5g40mhz5jynpslap5pgw1y3-apple-framework-Accelerate' from 'https://cache.nixos.org'...
copying path '/nix/store/1c6iq80v28lhqc2gkbc290vm3h0j6qma-apple-framework-SystemConfiguration' from 'https://cache.nixos.org'...
copying path '/nix/store/a4lyfalgf2xq66k66ry59fd4abmc6nhz-apple-lib-xpc' from 'https://cache.nixos.org'...
copying path '/nix/store/2bylgccfrwbfydgbjpcl67w0k1zlb15j-bash-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/rkw7rc863y1flw89fnxwradjlxb3j9cg-apple-framework-IOSurface' from 'https://cache.nixos.org'...
copying path '/nix/store/9gr0fl1w1wm0vqgd9jkxg05l59a0pwh4-bzip2-1.0.6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/wz2iv5nx6x3mpk5739780xbxlybnlxyz-apple-framework-CoreGraphics' from 'https://cache.nixos.org'...
copying path '/nix/store/qdgfrx1g2ks4zygvbfyb9wrxr3g42ir2-apple-framework-OpenCL' from 'https://cache.nixos.org'...
copying path '/nix/store/ag62l25mlvmg2xyf3501q32pxkrkkhx0-apple-framework-CoreText' from 'https://cache.nixos.org'...
copying path '/nix/store/7nnz5glrzzxc0paz1z6mvrdigbzgx0y8-apple-framework-ImageIO' from 'https://cache.nixos.org'...
copying path '/nix/store/n81p8b4lbdcs37viwr7j1l92j8i3x02y-bzip2-1.0.6.0.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/k6j58qb133vh19d5mnajsjdms31vjwnz-apple-framework-ApplicationServices' from 'https://cache.nixos.org'...
copying path '/nix/store/ynxxd541v6cbp9wyp4bd7wki15b0gmk7-bzip2-1.0.6.0.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3mz3ck8vshv7pjlkmavgi7y397dwx81q-apple-framework-CoreVideo' from 'https://cache.nixos.org'...
copying path '/nix/store/yp9ss5kfqshcar4n3k2a2pixsvlb4hcl-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/2ysl54vrpc5ydmf0hsmfa7c5187j533g-apple-framework-QuartzCore' from 'https://cache.nixos.org'...
copying path '/nix/store/mg8zm5dl7l414jhbg8s89fj5rx68a8hl-ed-1.16' from 'https://cache.nixos.org'...
copying path '/nix/store/x478p1y70vl19wpj040bdw5p9bhzp1gm-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/jlgmxmqdpw1ifhv4f2kn316fvwgb464y-fontconfig-2.12.6' from 'https://cache.nixos.org'...
copying path '/nix/store/5m81la883a4f0avahzwgv47j8m9m1v4a-fribidi-1.0.7' from 'https://cache.nixos.org'...
copying path '/nix/store/xzdylblwm83dbq59yzajsmq6jxckydhc-gawk-5.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/g20yjbw0rmsqj1q3991xihfrkgdm6r4z-gnumake-4.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/b3xhr4ypc0ffps7ybfs1qnpkq8lrb7f4-check-0.14.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vgwccfp9r5nyn40sj0inc9b2balxlvwz-gnused-4.8' from 'https://cache.nixos.org'...
copying path '/nix/store/3r397hqqq37zqrdrqdnxp86a0k0wyida-gzip-1.10' from 'https://cache.nixos.org'...
copying path '/nix/store/gmrzca37cjr3q960mdi5qn1wgnvags8i-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/a469ns9ib3r845gqy2zwgadaw4ff9gfd-libc++abi-7.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vz0qyw4pbdd5gk2jpns50fgnvagmsf4r-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/ynjca2rq4czmfw7karf2qk38yfdjr033-libc++-7.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dwrywawg9vrmcixsmmmmnnmbxnybq7xv-libffi-3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/sjrzp90d9vnir8vzwisglfh3gvicndy6-ICU-osx-10.10.5' from 'https://cache.nixos.org'...
copying path '/nix/store/g84ccznffb91lj7a0wpcl7xfkgkyi71s-cctools-port' from 'https://cache.nixos.org'...
copying path '/nix/store/mp2xq5jg7xd6q75hwdgh9akvxvf86lya-compiler-rt-7.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7mgwmvfjhwzb5qdj7f9v2n29ma0l2wgm-gmp-6.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9miidzlbc9419n1xgiwhidk7kb4bjn37-compiler-rt-7.1.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5k3i85cwvfbvawv2whgrpyyji318qvha-coreutils-8.31' from 'https://cache.nixos.org'...
copying path '/nix/store/ilwkq1ziq569d2hpd2dxk7r14cn42c9w-libffi-3.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/391l1id458rrcsyl87c330n9vcnpjamg-diffutils-3.7' from 'https://cache.nixos.org'...
copying path '/nix/store/xbqp41nccgw5gaspxqm3y0zbw8hg20wy-findutils-4.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/j11510zfhcsxyfdj8ayhs93y99wj9h68-libiconv-osx-10.12.6' from 'https://cache.nixos.org'...
copying path '/nix/store/6ciivbivzfnbf2wdn5rv8kf9azi0qgbj-libkrb5-1.18' from 'https://cache.nixos.org'...
copying path '/nix/store/56yf5izlv1286d7fnidxndazrd43c4h8-gettext-0.20.1' from 'https://cache.nixos.org'...
copying path '/nix/store/930pfxxbsgmsl8qinbq3zl8q0y6f2id6-ncurses-6.2' from 'https://cache.nixos.org'...
copying path '/nix/store/dad9vg3f0n4h5y82p3syqrxmflwn4vq5-gnutar-1.32' from 'https://cache.nixos.org'...
copying path '/nix/store/6vnpj6vdm95f7m9fs435cc621r1nm4i8-ncurses-6.2-man' from 'https://cache.nixos.org'...
copying path '/nix/store/qhqfhbwwskgqa3g6b89j65hz5pzd6v13-nghttp2-1.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/irbzih9lz0d7j3kxhivjjn52cmvbx16k-ncurses-6.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hy01sm6n595ingal0n3mzl4cvzvyky89-objc4-osx-10.12.6' from 'https://cache.nixos.org'...
copying path '/nix/store/piap64r73d8w8smd1yvsq5zk24v0y82p-openssl-1.1.1g' from 'https://cache.nixos.org'...
copying path '/nix/store/9n09ac5lvkidm5mqryhfpsmm819dhh2y-apple-framework-Foundation' from 'https://cache.nixos.org'...
copying path '/nix/store/0caanhnlhlwmy77gpc2san2py2jj2r1s-patch-2.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/qhinxv629h370dyza1hwdbw1nqzxl64y-apple-framework-Carbon' from 'https://cache.nixos.org'...
copying path '/nix/store/xfww6abn7qx11wzns3m9d2vrspcpsg0d-pcre-8.44' from 'https://cache.nixos.org'...
copying path '/nix/store/spravcdiwvb97s7hjza8wwi6sc0zcnl0-apple-framework-AudioUnit' from 'https://cache.nixos.org'...
copying path '/nix/store/a0a8zydfnx5dggpranxl2wp7sfa3wdgb-gnugrep-3.4' from 'https://cache.nixos.org'...
copying path '/nix/store/g08scm1wk7l3ssh8ns111n76y56hppsy-apple-framework-AppKit' from 'https://cache.nixos.org'...
copying path '/nix/store/qzahyrgra7ig2gl2zvw8g8i2my8xi9nn-perl5.30.2-Encode-Locale-1.05' from 'https://cache.nixos.org'...
copying path '/nix/store/crnpg695f3q6wafy0bxx6g1mlbs2rvpz-apple-framework-Cocoa' from 'https://cache.nixos.org'...
copying path '/nix/store/fv5n6s84cmjp8ifklcgl5dyjalsigi6n-perl5.30.2-FCGI-ProcManager-0.28' from 'https://cache.nixos.org'...
copying path '/nix/store/ch9q8z0k0qdnpa2n09x90xg9jk71lma3-hidapi-0.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/byaxv04562qsdnf265byv4rqcl44ldgg-perl5.30.2-HTML-TagCloud-0.38' from 'https://cache.nixos.org'...
copying path '/nix/store/icm7i6id9r5919csgq5526675zbfm07x-perl5.30.2-HTML-Tagset-3.20' from 'https://cache.nixos.org'...
copying path '/nix/store/yxcif0yzyavwkpk9krswvr76vbzmpiz8-perl5.30.2-IO-HTML-1.001' from 'https://cache.nixos.org'...
copying path '/nix/store/asvani9q0pcy6ymmwv1m1nqzij87sncr-perl5.30.2-LWP-MediaTypes-6.04' from 'https://cache.nixos.org'...
copying path '/nix/store/1rw0jicf24gps812khx84j23p8dwz6pa-perl5.30.2-Test-Needs-0.002006' from 'https://cache.nixos.org'...
copying path '/nix/store/xbx83rw5ya4cfglk181gjniqmcgxylns-perl5.30.2-Test-RequiresInternet-0.05' from 'https://cache.nixos.org'...
copying path '/nix/store/h79p4zcgsapvqjg66r4bj1j85qavrlav-perl5.30.2-Time-Local-1.30' from 'https://cache.nixos.org'...
copying path '/nix/store/lb0nfx95757a66lx0hqvn1h51nnapskd-perl5.30.2-TimeDate-2.31' from 'https://cache.nixos.org'...
copying path '/nix/store/7wn2y03mdzq303cn04lmhiav4fb5hqm1-perl5.30.2-Try-Tiny-0.30' from 'https://cache.nixos.org'...
copying path '/nix/store/54g4m6y0ai4zj7vb4fha83yaxizf2pc0-perl5.30.2-HTTP-Date-6.05' from 'https://cache.nixos.org'...
copying path '/nix/store/rparkly0nklnd865iv2i8c5ycd3jw3dk-perl5.30.2-Test-Fatal-0.014' from 'https://cache.nixos.org'...
copying path '/nix/store/wr4jv4r4jq5ig083szn8l01wivdyvk2p-perl5.30.2-File-Listing-6.04' from 'https://cache.nixos.org'...
copying path '/nix/store/kd59zxbvxw7v2pwrs5h324gx45pq8cnv-perl5.30.2-URI-1.76' from 'https://cache.nixos.org'...
copying path '/nix/store/00vd1sji4dw414gjdhag6zkcnkabqzff-xkeyboard-config-2.27' from 'https://cache.nixos.org'...
copying path '/nix/store/v907dc7cwj5zlfwrmbz0kavqfmz1rbbz-perl5.30.2-HTTP-Message-6.18' from 'https://cache.nixos.org'...
copying path '/nix/store/mzqlqll8zdr2m7aqxncnqiyni707rdhl-perl5.30.2-Net-HTTP-6.19' from 'https://cache.nixos.org'...
copying path '/nix/store/l3wn3a2215g75x6vzsa26cq28l47ykc7-perl5.30.2-HTTP-Cookies-6.08' from 'https://cache.nixos.org'...
copying path '/nix/store/4cvw0zf77c93iksdls5zvwvd7gscqdwp-perl5.30.2-HTTP-Daemon-6.01' from 'https://cache.nixos.org'...
copying path '/nix/store/vf1igvd6bbcch50winr219grkgnxgbgv-perl5.30.2-HTTP-Negotiate-6.01' from 'https://cache.nixos.org'...
copying path '/nix/store/xj36m83wwx5rhx9129l7fh60nqf5chxy-perl5.30.2-WWW-RobotRules-6.02' from 'https://cache.nixos.org'...
copying path '/nix/store/2jklblwig1qkgyq13sggkgragqmf2pvf-xorgproto-2019.1' from 'https://cache.nixos.org'...
copying path '/nix/store/d0qk228va0pwxxmpm8587wyz2kk1y9kw-xz-5.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/aax9j24s2l2b8r54k1m9wdjvdj7zvnia-zlib-1.2.11' from 'https://cache.nixos.org'...
copying path '/nix/store/f8lmynp8jxng8fx5v97lbrrbr0d7azjf-xz-5.2.5-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/mns8rnal03l8cwgcbb0bxf6hsvxwd5l2-binutils-2.31.1' from 'https://cache.nixos.org'...
copying path '/nix/store/89izga0fyixmzqy2sy7p0c6xln23x61k-libssh2-1.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/96xjj5rivp9r2ld3h1pb7frz8q0qlh4n-libxml2-2.9.10' from 'https://cache.nixos.org'...
copying path '/nix/store/76n0pz41m1sbjhbyans97s8cvaxlhdn1-curl-7.69.1' from 'https://cache.nixos.org'...
copying path '/nix/store/5kiaa9z679bf9cs6v14029q5nfy2h8k8-llvm-7.1.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/rvvzbmw0wcdk0pqj5qbqwzacw3469i8a-swift-corefoundation' from 'https://cache.nixos.org'...
copying path '/nix/store/9vb0mdfnjyi8dq3cqfdrhzzwynkdicps-clang-7.1.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/gpjl24qmnnc1y1czv227ralywrvx57j9-configd-osx-10.8.5' from 'https://cache.nixos.org'...
copying path '/nix/store/gi2i0sdcr8p5lfddf3j7p66x0vkvkbhm-clang-7.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9lppf7hxzfy91708484x1s4d2zzhyl9c-expat-2.2.8' from 'https://cache.nixos.org'...
copying path '/nix/store/21hif6wzw329hzlf3cyqnccfwzlvn8gv-gdbm-1.18.1' from 'https://cache.nixos.org'...
copying path '/nix/store/wria4qxya1ps4db0b9bz1yqmqfyzgpsf-expat-2.2.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/10kx337q4rbp7m26wkali60jbfwfcvc1-gettext-0.20.1' from 'https://cache.nixos.org'...
copying path '/nix/store/y6gzd1xhfqagrln5vdinyxfrdyv44krm-gnum4-1.4.18' from 'https://cache.nixos.org'...
copying path '/nix/store/b9ss12h4igyi5fld1k4cg6bxq108b1j6-glib-2.64.1' from 'https://cache.nixos.org'...
copying path '/nix/store/wsb84s9hv88dgmgqd1qrrbg9av2wxwxx-bison-3.5.4' from 'https://cache.nixos.org'...
copying path '/nix/store/iasmj0fgk1c7riydli8d7m8zcsb63xpm-flex-2.6.4' from 'https://cache.nixos.org'...
copying path '/nix/store/mbly6nl21bglwilr08bgasxj2kshvd8h-glib-2.64.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/276r47smjpmp5zmgx9bqvxksklq3vb97-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/kdr4m9s5y9b75an3gp6cbgqr3rc87zcd-libXau-1.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/hsygd6v2v2hxi9skvabjpzw87xbq8qc5-libXdmcp-1.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/qxcmrkznl2d40siscf753h3cs7n3m2hz-libcbor-unstable-2019-07-25' from 'https://cache.nixos.org'...
copying path '/nix/store/l80bzk2x7wb7vm2nk1qsflvvbjfkp82n-libedit-20191231-3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/c8nyg6gwndzzbgcdsjx8nbsvxh6g2krx-libjpeg-turbo-2.0.4' from 'https://cache.nixos.org'...
copying path '/nix/store/96yr538f4dkjl3p7w5b5r2prrgfs3g3r-libkrb5-1.18' from 'https://cache.nixos.org'...
copying path '/nix/store/s4a8sn2zyafkc4jw6bwf0dsp07nj9vc2-libjpeg-turbo-2.0.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/ihdpvi2ky58nlmj9dzlfp1bzf23ds0dp-libpng-apng-1.6.37' from 'https://cache.nixos.org'...
copying path '/nix/store/cb7bffl5jp31db3iqahl1bc922jbmgbk-libjpeg-turbo-2.0.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jc2f867kfj2ncpkp2mhn2qgnrgxx3xkg-freetype-2.10.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ljrvnzwz2zh698ia906f6nfnpm3jiv9m-libtiff-4.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ls6cb7ir2bvhwb4ys69h03y5wji96gip-fontconfig-2.12.6-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/jldshc9ghf8sj4bqfz9a9b5viwlpyb9g-harfbuzz-2.6.4' from 'https://cache.nixos.org'...
copying path '/nix/store/3m81cwnzqykw21gn0qqjdnvszay6pa46-fontconfig-2.12.6-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/nbdbzpj5f7rvz5pcn2rqqlglcfgl3lvn-libtiff-4.1.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/jvfm1w3plrgb3d7z1ljqdv0hjzqpfr1z-libtool-2.4.6-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/31amyjnq0dmj7d2zvr81ix5x4x3hfmaz-libxcb-1.13.1' from 'https://cache.nixos.org'...
copying path '/nix/store/xg8l3ifhrcxzagd11gnw4x2zxwb3hdqb-libxml2-2.9.10' from 'https://cache.nixos.org'...
copying path '/nix/store/fcn4cfpnv37m7fv1l4hrk0hfb9gjb78w-libX11-1.6.8' from 'https://cache.nixos.org'...
copying path '/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3brylg8cq4pynnchh5x6whi751czg32m-gdk-pixbuf-2.40.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yyxs57xrqydmg8zlkbqsmg2abwzx635z-libX11-1.6.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xaxnirl61c5lzxd6mhhpbanmxn1x5mbk-libxkbcommon-0.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/y4f36sr2r7caybkds2j5qv9vwhhxh75m-lndir-1.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/58zq975rzpla3i8d3xl4z21fyzql3nb9-libxkbcommon-0.10.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/v3i7xrwyzv7pkm00mzk25liwxx14rb18-nghttp2-1.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/a6n4gx8sl6ahb7yf6cy8mqmlwg33iz86-openssl-1.1.1g' from 'https://cache.nixos.org'...
copying path '/nix/store/50glqb63hgy1ilqpwlhb7m8rgw10spaz-pcre2-10.34' from 'https://cache.nixos.org'...
copying path '/nix/store/b9p0ikrc36xhlx25k1rxl5wibhgc92mm-libfido2-1.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/z17008ng5gjxw4x81q47f5pw9bkf4msk-libssh2-1.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vkn67qcgm09n5i8c1pac0cnnia9kyk1k-openssh-8.2p1' from 'https://cache.nixos.org'...
copying path '/nix/store/i7gg3yv6abvxr3990dd16s372mr16apy-curl-7.69.1' from 'https://cache.nixos.org'...
copying path '/nix/store/47zdg7pzqr0gzx78s7hqwnlv7bsg2rss-perl-5.30.2' from 'https://cache.nixos.org'...
copying path '/nix/store/mjbd5k47sp9gp1lbhfxb7bq3csdvsihq-perl5.30.2-FCGI-0.79' from 'https://cache.nixos.org'...
copying path '/nix/store/rb3xp4ivdcvf1kg78g0br3mqsadphlsx-autoconf-2.69' from 'https://cache.nixos.org'...
copying path '/nix/store/wrmixikb4dzqr1z7k2p7gyhq9x2nq43a-automake-1.16.2' from 'https://cache.nixos.org'...
copying path '/nix/store/gic8cv8bc0kygnh9s0ni8iar25afybf1-perl5.30.2-HTML-Parser-3.72' from 'https://cache.nixos.org'...
copying path '/nix/store/2vg0jywiqs4xq3gkf7j2b2kqc3w57y52-perl5.30.2-TermReadKey-2.38' from 'https://cache.nixos.org'...
copying path '/nix/store/669p09a90d8r5bmzdzz6ybrd109j8cgs-perl5.30.2-CGI-4.45' from 'https://cache.nixos.org'...
copying path '/nix/store/2nv6897s2gxa4qqbcc42zfh5ryw5bs9r-perl5.30.2-libwww-perl-6.43' from 'https://cache.nixos.org'...
copying path '/nix/store/qm61b1a5f2vdib3svah3jws52k6zv0b3-perl5.30.2-CGI-Fast-2.15' from 'https://cache.nixos.org'...
copying path '/nix/store/v4kzvp1rzhii198k3a7p5lilgirz9sxc-pixman-0.38.4' from 'https://cache.nixos.org'...
copying path '/nix/store/ylr8cdhc5c5zhsip29zjvdszqlyn918y-pkg-config-0.29.2' from 'https://cache.nixos.org'...
copying path '/nix/store/6147hmn6r14spx82pc2v621afr8w8d0a-cairo-1.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/l620mzy7rnqmdbjbhr4hwirxid21a1vh-readline-6.3p08' from 'https://cache.nixos.org'...
copying path '/nix/store/sbfh4wv9p3iidnbi12fjga0mdj40g56i-harfbuzz-2.6.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/phw5a9xfqynzy0g32ggplswka6p8cyai-pango-1.44.7' from 'https://cache.nixos.org'...
copying path '/nix/store/w62g45ix1105fbz53r8v5k98bcpp3fn1-sqlite-3.31.1' from 'https://cache.nixos.org'...
copying path '/nix/store/d1ldzcn5fp2j9g5038yc1l78fzg20bnz-librsvg-2.48.2' from 'https://cache.nixos.org'...
copying path '/nix/store/a47iivkrxn3q4qaf8wdyfq3jc0rvfcc0-pango-1.44.7-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/zxgfqss03xih1qy7ivmkpbbzxzzam514-python3-3.7.7' from 'https://cache.nixos.org'...
copying path '/nix/store/l6s2z3wz2lrimrc7wy0lbrmrxjw9d5fh-stdenv-darwin' from 'https://cache.nixos.org'...
copying path '/nix/store/8976lghmxgn8xdlikzh5z5gncy3a3yiz-git-2.26.2' from 'https://cache.nixos.org'...
copying path '/nix/store/x55rr16bqw9ba9y0sbmxd2ddif9h9zd9-which-2.21' from 'https://cache.nixos.org'...
copying path '/nix/store/jg3z0lw7gc3yz7kszjak1c0vs4jwcmx1-xcb-util-0.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/w6lrbacd9j0a05q4c9vxnsr9ib0hhhrd-xcb-util-wm-0.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2z3wpsmb0dxxm18prm6x3bcgxpz9bk1k-xcb-util-wm-0.4.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vz5c01i6rnb0va2fdh0q4v65xy3ww064-xcb-util-xrm-1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/8q9i9403ldrqf0jj9xzanmzr1hgvyw99-xz-5.2.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fisk4j2i360fc8nq6zr77q685driaz0g-zlib-1.2.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rdcyycik0gnzg3xngj1kwknh5d1iqffc-glib-2.64.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/a3azj9232d9j4nfqq91yxvqww7cd1vab-libpng-apng-1.6.37-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f900s4dbjgil8k3i3h67mm3q5mzq58vp-libtiff-4.1.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hn1ra1j522yc2sjshj9ns4b6vrqv3z59-freetype-2.10.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zb4r5fjhnir5qgfl9cmhh1w3hpql680d-gdk-pixbuf-2.40.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vmagn024v0r2hd3aa7snss5jsfyqgd98-fontconfig-2.12.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/d866b6y6r7zkhk8a1js57vjbrm72p1kh-llvm-7.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1kjzvlz9z9l5prvyj3j3kmhd1x5l8raz-cairo-1.16.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/41rrr9hihbzpbnvj5y14dq9dzkp5l60c-cctools-binutils-darwin-927.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/4k8spf9ghyf0pp5lk4pyrz4nb5l5c069-librsvg-2.48.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zv0j3s2bq245vzqyi5cmqj1wzp0f893r-cctools-binutils-darwin-wrapper-927.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/dcs99c0m65zjqxpbsbxish34axaxfz29-pango-1.44.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5wlahs4vx3iwxngps3gfaydbafpdgf5i-clang-wrapper-7.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/csj1w5mph3wa0przxs44minnv7ibscjd-libtool-2.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/0np9zfyh5rq4kymr2ldqj5w2n82v1n30-stdenv-darwin' from 'https://cache.nixos.org'...
copying path '/nix/store/r66f6lh5pfb47ag0s6cybw08by0w58qr-hook' from 'https://cache.nixos.org'...
building '/nix/store/dkx550606k305zd52xgjc93w860llzfi-libstartup-notification-0.12.drv'...
unpacking sources
unpacking source archive /nix/store/bbqnd6qxw97v4dh2dxlysp0kckfvdj51-startup-notification-0.12.tar.gz
source root is startup-notification-0.12
setting SOURCE_DATE_EPOCH to timestamp 1305556226 of file startup-notification-0.12/config.h.in
patching sources
configuring
fixing libtool script ./ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/27qahhv1dybsfiajw081zb64yqzysh99-libstartup-notification-0.12
checking for a BSD-compatible install... /nix/store/5k3i85cwvfbvawv2whgrpyyji318qvha-coreutils-8.31/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/5k3i85cwvfbvawv2whgrpyyji318qvha-coreutils-8.31/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether to enable maintainer-specific portions of Makefiles... no
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking for style of include used by make... GNU
checking dependency style of clang... none
checking for library containing strerror... none required
checking how to run the C preprocessor... clang -E
checking for grep that handles long lines and -e... /nix/store/a0a8zydfnx5dggpranxl2wp7sfa3wdgb-gnugrep-3.4/bin/grep
checking for egrep... /nix/store/a0a8zydfnx5dggpranxl2wp7sfa3wdgb-gnugrep-3.4/bin/grep -E
checking for ANSI C header files... yes
checking build system type... x86_64-apple-darwin18.7.0
checking host system type... x86_64-apple-darwin18.7.0
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/vgwccfp9r5nyn40sj0inc9b2balxlvwz-gnused-4.8/bin/sed
checking for fgrep... /nix/store/a0a8zydfnx5dggpranxl2wp7sfa3wdgb-gnugrep-3.4/bin/grep -F
checking for ld used by clang... ld
checking if the linker (ld) is GNU ld... no
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 196608
checking whether the shell understands some XSI constructs... yes
checking whether the shell understands "+="... yes
checking how to convert x86_64-apple-darwin18.7.0 file names to x86_64-apple-darwin18.7.0 format... func_convert_file_noop
checking how to convert x86_64-apple-darwin18.7.0 file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for objdump... objdump
checking how to recognize dependent libraries... pass_all
checking for dlltool... dlltool
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... no
checking for strip... strip
checking for ranlib... ranlib
checking command to parse nm output from clang object... ok
checking for sysroot... no
checking for mt... no
checking if : is a manifest tool... no
checking for dsymutil... dsymutil
checking for nmedit... no
checking for lipo... lipo
checking for otool... otool
checking for otool64... no
checking for -single_module linker flag... yes
checking for -exported_symbols_list linker flag... yes
checking for -force_load linker flag... no
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if clang supports -fno-rtti -fno-exceptions... yes
checking for clang option to produce PIC... -fno-common -DPIC
checking if clang PIC flag -fno-common -DPIC works... yes
checking if clang static flag -static works... no
checking if clang supports -c -o file.o... yes
checking if clang supports -c -o file.o... (cached) yes
checking whether the clang linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin18.7.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking for X... libraries , headers
checking for gethostbyname... yes
checking for connect... yes
checking for remove... yes
checking for shmat... yes
checking for IceConnectionNumber in -lICE... no
checking if malloc() and friends prototypes are sn-util.h compatible... yes
checking whether realloc (NULL,) will work... yes
checking execinfo.h usability... yes
checking execinfo.h presence... yes
checking for execinfo.h... yes
checking for backtrace... yes
checking for pkg-config... /nix/store/ylr8cdhc5c5zhsip29zjvdszqlyn918y-pkg-config-0.29.2/bin/pkg-config
checking pkg-config is at least version 0.9.0... yes
checking for xcb... yes
checking for xcb_aux... yes
checking for xcb_event... yes
checking for x11_xcb... yes
configure: creating ./config.status
config.status: creating Makefile
config.status: creating libsn/Makefile
config.status: creating test/Makefile
config.status: creating doc/Makefile
config.status: creating libstartup-notification-1.0.pc
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
building
build flags: SHELL=/nix/store/2bylgccfrwbfydgbjpcl67w0k1zlb15j-bash-4.4-p23/bin/bash
make  all-recursive
make[1]: Entering directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12'
Making all in libsn
make[2]: Entering directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12/libsn'
/nix/store/2bylgccfrwbfydgbjpcl67w0k1zlb15j-bash-4.4-p23/bin/bash ../libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I.. -I.. -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/yyxs57xrqydmg8zlkbqsmg2abwzx635z-libX11-1.6.8-dev/include -I/nix/store/2jklblwig1qkgyq13sggkgragqmf2pvf-xorgproto-2019.1/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -DSN_API_NOT_YET_FROZEN=1    -g -O2 -Wall -c -o sn-common.lo sn-common.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/yyxs57xrqydmg8zlkbqsmg2abwzx635z-libX11-1.6.8-dev/include -I/nix/store/2jklblwig1qkgyq13sggkgragqmf2pvf-xorgproto-2019.1/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -DSN_API_NOT_YET_FROZEN=1 -g -O2 -Wall -c sn-common.c  -fno-common -DPIC -o .libs/sn-common.o
/nix/store/2bylgccfrwbfydgbjpcl67w0k1zlb15j-bash-4.4-p23/bin/bash ../libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I.. -I.. -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/yyxs57xrqydmg8zlkbqsmg2abwzx635z-libX11-1.6.8-dev/include -I/nix/store/2jklblwig1qkgyq13sggkgragqmf2pvf-xorgproto-2019.1/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -DSN_API_NOT_YET_FROZEN=1    -g -O2 -Wall -c -o sn-internals.lo sn-internals.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/yyxs57xrqydmg8zlkbqsmg2abwzx635z-libX11-1.6.8-dev/include -I/nix/store/2jklblwig1qkgyq13sggkgragqmf2pvf-xorgproto-2019.1/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -DSN_API_NOT_YET_FROZEN=1 -g -O2 -Wall -c sn-internals.c  -fno-common -DPIC -o .libs/sn-internals.o
/nix/store/2bylgccfrwbfydgbjpcl67w0k1zlb15j-bash-4.4-p23/bin/bash ../libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I.. -I.. -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/yyxs57xrqydmg8zlkbqsmg2abwzx635z-libX11-1.6.8-dev/include -I/nix/store/2jklblwig1qkgyq13sggkgragqmf2pvf-xorgproto-2019.1/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -DSN_API_NOT_YET_FROZEN=1    -g -O2 -Wall -c -o sn-launchee.lo sn-launchee.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/yyxs57xrqydmg8zlkbqsmg2abwzx635z-libX11-1.6.8-dev/include -I/nix/store/2jklblwig1qkgyq13sggkgragqmf2pvf-xorgproto-2019.1/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -DSN_API_NOT_YET_FROZEN=1 -g -O2 -Wall -c sn-launchee.c  -fno-common -DPIC -o .libs/sn-launchee.o
/nix/store/2bylgccfrwbfydgbjpcl67w0k1zlb15j-bash-4.4-p23/bin/bash ../libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I.. -I.. -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/yyxs57xrqydmg8zlkbqsmg2abwzx635z-libX11-1.6.8-dev/include -I/nix/store/2jklblwig1qkgyq13sggkgragqmf2pvf-xorgproto-2019.1/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -DSN_API_NOT_YET_FROZEN=1    -g -O2 -Wall -c -o sn-launcher.lo sn-launcher.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/yyxs57xrqydmg8zlkbqsmg2abwzx635z-libX11-1.6.8-dev/include -I/nix/store/2jklblwig1qkgyq13sggkgragqmf2pvf-xorgproto-2019.1/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -DSN_API_NOT_YET_FROZEN=1 -g -O2 -Wall -c sn-launcher.c  -fno-common -DPIC -o .libs/sn-launcher.o
/nix/store/2bylgccfrwbfydgbjpcl67w0k1zlb15j-bash-4.4-p23/bin/bash ../libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I.. -I.. -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/yyxs57xrqydmg8zlkbqsmg2abwzx635z-libX11-1.6.8-dev/include -I/nix/store/2jklblwig1qkgyq13sggkgragqmf2pvf-xorgproto-2019.1/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -DSN_API_NOT_YET_FROZEN=1    -g -O2 -Wall -c -o sn-list.lo sn-list.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/yyxs57xrqydmg8zlkbqsmg2abwzx635z-libX11-1.6.8-dev/include -I/nix/store/2jklblwig1qkgyq13sggkgragqmf2pvf-xorgproto-2019.1/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -DSN_API_NOT_YET_FROZEN=1 -g -O2 -Wall -c sn-list.c  -fno-common -DPIC -o .libs/sn-list.o
/nix/store/2bylgccfrwbfydgbjpcl67w0k1zlb15j-bash-4.4-p23/bin/bash ../libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I.. -I.. -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/yyxs57xrqydmg8zlkbqsmg2abwzx635z-libX11-1.6.8-dev/include -I/nix/store/2jklblwig1qkgyq13sggkgragqmf2pvf-xorgproto-2019.1/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -DSN_API_NOT_YET_FROZEN=1    -g -O2 -Wall -c -o sn-monitor.lo sn-monitor.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/yyxs57xrqydmg8zlkbqsmg2abwzx635z-libX11-1.6.8-dev/include -I/nix/store/2jklblwig1qkgyq13sggkgragqmf2pvf-xorgproto-2019.1/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -DSN_API_NOT_YET_FROZEN=1 -g -O2 -Wall -c sn-monitor.c  -fno-common -DPIC -o .libs/sn-monitor.o
/nix/store/2bylgccfrwbfydgbjpcl67w0k1zlb15j-bash-4.4-p23/bin/bash ../libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I.. -I.. -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/yyxs57xrqydmg8zlkbqsmg2abwzx635z-libX11-1.6.8-dev/include -I/nix/store/2jklblwig1qkgyq13sggkgragqmf2pvf-xorgproto-2019.1/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -DSN_API_NOT_YET_FROZEN=1    -g -O2 -Wall -c -o sn-util.lo sn-util.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/yyxs57xrqydmg8zlkbqsmg2abwzx635z-libX11-1.6.8-dev/include -I/nix/store/2jklblwig1qkgyq13sggkgragqmf2pvf-xorgproto-2019.1/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -DSN_API_NOT_YET_FROZEN=1 -g -O2 -Wall -c sn-util.c  -fno-common -DPIC -o .libs/sn-util.o
/nix/store/2bylgccfrwbfydgbjpcl67w0k1zlb15j-bash-4.4-p23/bin/bash ../libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I.. -I.. -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/yyxs57xrqydmg8zlkbqsmg2abwzx635z-libX11-1.6.8-dev/include -I/nix/store/2jklblwig1qkgyq13sggkgragqmf2pvf-xorgproto-2019.1/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -DSN_API_NOT_YET_FROZEN=1    -g -O2 -Wall -c -o sn-xmessages.lo sn-xmessages.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/yyxs57xrqydmg8zlkbqsmg2abwzx635z-libX11-1.6.8-dev/include -I/nix/store/2jklblwig1qkgyq13sggkgragqmf2pvf-xorgproto-2019.1/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -DSN_API_NOT_YET_FROZEN=1 -g -O2 -Wall -c sn-xmessages.c  -fno-common -DPIC -o .libs/sn-xmessages.o
/nix/store/2bylgccfrwbfydgbjpcl67w0k1zlb15j-bash-4.4-p23/bin/bash ../libtool --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I.. -I.. -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/yyxs57xrqydmg8zlkbqsmg2abwzx635z-libX11-1.6.8-dev/include -I/nix/store/2jklblwig1qkgyq13sggkgragqmf2pvf-xorgproto-2019.1/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -DSN_API_NOT_YET_FROZEN=1    -g -O2 -Wall -c -o sn-xutils.lo sn-xutils.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -I/nix/store/r7wm4s15wc57xqpkwagrwarwzys1pkkq-xcb-util-0.4.0-dev/include -I/nix/store/yyxs57xrqydmg8zlkbqsmg2abwzx635z-libX11-1.6.8-dev/include -I/nix/store/2jklblwig1qkgyq13sggkgragqmf2pvf-xorgproto-2019.1/include -I/nix/store/rrqixpgpa8knlxplgjnx9qsxz5dv5n9m-libxcb-1.13.1-dev/include -DSN_API_NOT_YET_FROZEN=1 -g -O2 -Wall -c sn-xutils.c  -fno-common -DPIC -o .libs/sn-xutils.o
/nix/store/2bylgccfrwbfydgbjpcl67w0k1zlb15j-bash-4.4-p23/bin/bash ../libtool --tag=CC   --mode=link clang  -g -O2 -Wall -no-undefined  -o libstartup-notification-1.la -rpath /nix/store/27qahhv1dybsfiajw081zb64yqzysh99-libstartup-notification-0.12/lib sn-common.lo sn-internals.lo sn-launchee.lo sn-launcher.lo sn-list.lo sn-monitor.lo sn-util.lo sn-xmessages.lo sn-xutils.lo -L/nix/store/31amyjnq0dmj7d2zvr81ix5x4x3hfmaz-libxcb-1.13.1/lib -lxcb -L/nix/store/31amyjnq0dmj7d2zvr81ix5x4x3hfmaz-libxcb-1.13.1/lib -L/nix/store/jg3z0lw7gc3yz7kszjak1c0vs4jwcmx1-xcb-util-0.4.0/lib -lxcb-util -lxcb -L/nix/store/fcn4cfpnv37m7fv1l4hrk0hfb9gjb78w-libX11-1.6.8/lib -L/nix/store/31amyjnq0dmj7d2zvr81ix5x4x3hfmaz-libxcb-1.13.1/lib -lX11-xcb -lX11 -lxcb
libtool: link: clang -dynamiclib  -o .libs/libstartup-notification-1.0.dylib  .libs/sn-common.o .libs/sn-internals.o .libs/sn-launchee.o .libs/sn-launcher.o .libs/sn-list.o .libs/sn-monitor.o .libs/sn-util.o .libs/sn-xmessages.o .libs/sn-xutils.o   -L/nix/store/31amyjnq0dmj7d2zvr81ix5x4x3hfmaz-libxcb-1.13.1/lib -L/nix/store/jg3z0lw7gc3yz7kszjak1c0vs4jwcmx1-xcb-util-0.4.0/lib /nix/store/jg3z0lw7gc3yz7kszjak1c0vs4jwcmx1-xcb-util-0.4.0/lib/libxcb-util.dylib -L/nix/store/fcn4cfpnv37m7fv1l4hrk0hfb9gjb78w-libX11-1.6.8/lib /nix/store/fcn4cfpnv37m7fv1l4hrk0hfb9gjb78w-libX11-1.6.8/lib/libX11-xcb.dylib /nix/store/fcn4cfpnv37m7fv1l4hrk0hfb9gjb78w-libX11-1.6.8/lib/libX11.dylib /nix/store/31amyjnq0dmj7d2zvr81ix5x4x3hfmaz-libxcb-1.13.1/lib/libxcb.dylib  -O2   -install_name  /nix/store/27qahhv1dybsfiajw081zb64yqzysh99-libstartup-notification-0.12/lib/libstartup-notification-1.0.dylib -compatibility_version 1 -current_version 1.0 -Wl,-single_module
libtool: link: dsymutil .libs/libstartup-notification-1.0.dylib || :
libtool: link: (cd ".libs" && rm -f "libstartup-notification-1.dylib" && ln -s "libstartup-notification-1.0.dylib" "libstartup-notification-1.dylib")
libtool: link: ( cd ".libs" && rm -f "libstartup-notification-1.la" && ln -s "../libstartup-notification-1.la" "libstartup-notification-1.la" )
make[2]: Leaving directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12/libsn'
Making all in test
make[2]: Entering directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12/test'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12/test'
Making all in doc
make[2]: Entering directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12/doc'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12/doc'
make[2]: Entering directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12'
make[2]: Nothing to be done for 'all-am'.
make[2]: Leaving directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12'
make[1]: Leaving directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12'
installing
install flags: SHELL=/nix/store/2bylgccfrwbfydgbjpcl67w0k1zlb15j-bash-4.4-p23/bin/bash install
Making install in libsn
make[1]: Entering directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12/libsn'
make[2]: Entering directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12/libsn'
test -z "/nix/store/27qahhv1dybsfiajw081zb64yqzysh99-libstartup-notification-0.12/lib" || /nix/store/5k3i85cwvfbvawv2whgrpyyji318qvha-coreutils-8.31/bin/mkdir -p "/nix/store/27qahhv1dybsfiajw081zb64yqzysh99-libstartup-notification-0.12/lib"
 /nix/store/2bylgccfrwbfydgbjpcl67w0k1zlb15j-bash-4.4-p23/bin/bash ../libtool   --mode=install /nix/store/5k3i85cwvfbvawv2whgrpyyji318qvha-coreutils-8.31/bin/install -c   libstartup-notification-1.la '/nix/store/27qahhv1dybsfiajw081zb64yqzysh99-libstartup-notification-0.12/lib'
libtool: install: /nix/store/5k3i85cwvfbvawv2whgrpyyji318qvha-coreutils-8.31/bin/install -c .libs/libstartup-notification-1.0.dylib /nix/store/27qahhv1dybsfiajw081zb64yqzysh99-libstartup-notification-0.12/lib/libstartup-notification-1.0.dylib
libtool: install: (cd /nix/store/27qahhv1dybsfiajw081zb64yqzysh99-libstartup-notification-0.12/lib && { ln -s -f libstartup-notification-1.0.dylib libstartup-notification-1.dylib || { rm -f libstartup-notification-1.dylib && ln -s libstartup-notification-1.0.dylib libstartup-notification-1.dylib; }; })
libtool: install: /nix/store/5k3i85cwvfbvawv2whgrpyyji318qvha-coreutils-8.31/bin/install -c .libs/libstartup-notification-1.lai /nix/store/27qahhv1dybsfiajw081zb64yqzysh99-libstartup-notification-0.12/lib/libstartup-notification-1.la
test -z "/nix/store/27qahhv1dybsfiajw081zb64yqzysh99-libstartup-notification-0.12/include/startup-notification-1.0/libsn" || /nix/store/5k3i85cwvfbvawv2whgrpyyji318qvha-coreutils-8.31/bin/mkdir -p "/nix/store/27qahhv1dybsfiajw081zb64yqzysh99-libstartup-notification-0.12/include/startup-notification-1.0/libsn"
 /nix/store/5k3i85cwvfbvawv2whgrpyyji318qvha-coreutils-8.31/bin/install -c -m 644 sn.h sn-common.h sn-launchee.h sn-launcher.h sn-monitor.h sn-util.h '/nix/store/27qahhv1dybsfiajw081zb64yqzysh99-libstartup-notification-0.12/include/startup-notification-1.0/libsn'
make[2]: Leaving directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12/libsn'
make[1]: Leaving directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12/libsn'
Making install in test
make[1]: Entering directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12/test'
make[2]: Entering directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12/test'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12/test'
make[1]: Leaving directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12/test'
Making install in doc
make[1]: Entering directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12/doc'
make[2]: Entering directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12/doc'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12/doc'
make[1]: Leaving directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12/doc'
make[1]: Entering directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12'
make[2]: Entering directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12'
make[2]: Nothing to be done for 'install-exec-am'.
test -z "/nix/store/27qahhv1dybsfiajw081zb64yqzysh99-libstartup-notification-0.12/lib/pkgconfig" || /nix/store/5k3i85cwvfbvawv2whgrpyyji318qvha-coreutils-8.31/bin/mkdir -p "/nix/store/27qahhv1dybsfiajw081zb64yqzysh99-libstartup-notification-0.12/lib/pkgconfig"
 /nix/store/5k3i85cwvfbvawv2whgrpyyji318qvha-coreutils-8.31/bin/install -c -m 644 libstartup-notification-1.0.pc '/nix/store/27qahhv1dybsfiajw081zb64yqzysh99-libstartup-notification-0.12/lib/pkgconfig'
make[2]: Leaving directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12'
make[1]: Leaving directory '/private/var/folders/24/lnrtctcx65sc6qvs07_66mx80000gq/T/nix-build-libstartup-notification-0.12.drv-0/startup-notification-0.12'
post-installation fixup
strip is /nix/store/41rrr9hihbzpbnvj5y14dq9dzkp5l60c-cctools-binutils-darwin-927.0.2/bin/strip
stripping (with command strip and flags -S) in /nix/store/27qahhv1dybsfiajw081zb64yqzysh99-libstartup-notification-0.12/lib
patching script interpreter paths in /nix/store/27qahhv1dybsfiajw081zb64yqzysh99-libstartup-notification-0.12
building '/nix/store/c7mj39rvvwaf0xa1mna2dcmypmc7xr62-rofi-unwrapped-1.5.4.drv'...
unpacking sources
unpacking source archive /nix/store/zsi4bgvf6mp40nvjgarrn8qiq01i2h3m-rofi-1.5.4.tar.gz
source root is rofi-1.5.4
setting SOURCE_DATE_EPOCH to timestamp 1561984182 of file rofi-1.5.4/resources/resources.h
patching sources
autoreconfPhase
autoreconf: Entering directory `.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I subprojects/libnkutils -I subprojects/libgwater ${ACLOCAL_FLAGS}
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: running: /nix/store/rb3xp4ivdcvf1kg78g0br3mqsadphlsx-autoconf-2.69/bin/autoconf --force
autoreconf: running: /nix/store/rb3xp4ivdcvf1kg78g0br3mqsadphlsx-autoconf-2.69/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
autoreconf: Leaving directory `.'
configuring
patching script interpreter paths in script
script/rofi-sensible-terminal: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/2bylgccfrwbfydgbjpcl67w0k1zlb15j-bash-4.4-p23/bin/bash"
script/rofi-theme-selector: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/2bylgccfrwbfydgbjpcl67w0k1zlb15j-bash-4.4-p23/bin/bash"
script/get_git_rev.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/2bylgccfrwbfydgbjpcl67w0k1zlb15j-bash-4.4-p23/bin/bash"
configure flags: --disable-dependency-tracking --prefix=/nix/store/w4z4v56qd58smbq5sqrx3y98qji5k78k-rofi-unwrapped-1.5.4
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking whether clang understands -c and -o together... yes
checking for flex... flex
checking lex output file root... lex.yy
checking lex library... -lfl
checking whether yytext is a pointer... yes
checking for bison... bison -y
checking for a sed that does not truncate output... /nix/store/vgwccfp9r5nyn40sj0inc9b2balxlvwz-gnused-4.8/bin/sed
checking for grep that handles long lines and -e... /nix/store/a0a8zydfnx5dggpranxl2wp7sfa3wdgb-gnugrep-3.4/bin/grep
checking for gawk... gawk
checking for flex version... 2.6.4
checking for a BSD-compatible install... /nix/store/5k3i85cwvfbvawv2whgrpyyji318qvha-coreutils-8.31/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/5k3i85cwvfbvawv2whgrpyyji318qvha-coreutils-8.31/bin/mkdir -p
checking whether make sets $(MAKE)... yes
checking whether make supports the include directive... yes (GNU style)
checking whether make supports nested variables... yes
checking dependency style of clang... none
checking whether make supports nested variables... (cached) yes
checking whether we are using the GNU C compiler... (cached) yes
checking whether clang accepts -g... (cached) yes
checking for clang option to accept ISO C89... (cached) none needed
checking whether clang understands -c and -o together... (cached) yes
checking for clang option to accept ISO C99... none needed
checking how to run the C preprocessor... clang -E
checking for egrep... /nix/store/a0a8zydfnx5dggpranxl2wp7sfa3wdgb-gnugrep-3.4/bin/grep -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking minix/config.h usability... no
checking minix/config.h presence... no
checking for minix/config.h... no
checking whether it is safe to define __EXTENSIONS__... yes
checking for ranlib... ranlib
checking the archiver (ar) interface... ar
checking for getline... yes
checking for open... yes
checking for sysconf... yes
checking for strtok_r... yes
checking for flock... yes
checking for ftruncate... yes
checking for fcntl... yes
checking for setlocale... yes
checking for atexit... yes
checking for glob... yes
checking math.h usability... yes
checking math.h presence... yes
checking for math.h... yes
checking for library containing floor... none required
checking for library containing ceil... none required
checking sysexits.h usability... yes
checking sysexits.h presence... yes
checking for sysexits.h... yes
checking for pkg-config... /nix/store/ylr8cdhc5c5zhsip29zjvdszqlyn918y-pkg-config-0.29.2/bin/pkg-config
checking pkg-config is at least version 0.9.0... yes
checking for xkbcommon >= 0.4.1... yes
checking for gio-2.0... yes
checking for gobject-2.0... yes
checking for glib-2.0 >= 2.40 gio-unix-2.0 gmodule-2.0... yes
checking for glib-2.0 >= 2.36 xcb xcb-aux xcb-xkb xkbcommon xkbcommon-x11 xcb-ewmh xcb-icccm xcb-xrm xcb-randr xcb-xinerama... yes
checking for stdlib.h... (cached) yes
checking for pango pangocairo... yes
checking for cairo cairo-xcb... no
configure: error: Package requirements (cairo cairo-xcb) were not met:

No package 'cairo-xcb' found

Consider adjusting the PKG_CONFIG_PATH environment variable if you
installed software in a non-standard prefix.

Alternatively, you may set the environment variables cairo_CFLAGS
and cairo_LIBS to avoid the need to call pkg-config.
See the pkg-config man page for more details.
builder for '/nix/store/c7mj39rvvwaf0xa1mna2dcmypmc7xr62-rofi-unwrapped-1.5.4.drv' failed with exit code 1
cannot build derivation '/nix/store/x895nssf0xkha4jfrrl444srmh9p4js6-rofi-1.5.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/x895nssf0xkha4jfrrl444srmh9p4js6-rofi-1.5.4.drv' failed
</pre>

**Notify maintainers**

@worldofpeace
@mbakke

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.2`
 - channels(alex): `"nixpkgs-20.09pre225370.6bcb1dec8ea"`
 - nixpkgs: `/Users/alex/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: rofi
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87741
