From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bundler_HEAD: hash problems due to #8567
Date: Sun, 26 Jul 2015 15:49:28 +0000
Message-ID: <9005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9005
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to install `bundix` with `nix-env -i bundix` I get an incorrect hash error messsage:

```
output path ‘/nix/store/60ima6a5lr9m3giyhq8q488xgkbhzi1w-bundler-a2343c9’ should have r:sha256 hash ‘1vzm21fc37w89psxfk2fzi64zyb3gyhzr9smd6jk2r2kvgp6d38b’, instead has ‘1mvyy6ic41m4f56n1026pz9igbryq11mkj3b4hyr0v1siv4r95c4’
```

System info:

```
$ nix-env --version
nix-env (Nix) 1.9
$ uname -a
Linux hostname 4.0.5-1-ARCH #1 SMP PREEMPT Sat Jun 6 18:37:49 CEST 2015 x86_64 GNU/Linux
$ nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable
```

Here is the full trace:

```
$ nix-env -i bundix
installing ‘bundix’
these derivations will be built:
  /nix/store/xgl5z74r3c58052kmm0lcphg45ls6s13-mirrors-list.drv
  /nix/store/8yyamvj2rbbhii4k3lg0qjqp3hw18sfl-rubygems-2.4.1.tgz.drv
  /nix/store/10kr6zi8bgpga707aizc1m2sdsdcmfnb-rubygems-2.4.1.drv
  /nix/store/8ic754qq3l61cy7n47x6lvpqb9iikfh9-json2rb.drv
  /nix/store/lys5ha9f50md2q2dcwm1cb8sh8k668sd-bundix-c879cf9.drv
  /nix/store/ibaq2jj5l7jd76mmkiydijmj6v5vvfl2-gemset.rb.drv
  /nix/store/x350m9n17j7z74b738zap7w9x5gsx7c2-sources.rb.drv
  /nix/store/9ayy4s0ks5c3xvcm14jkdrhy5yw9nin0-sources.rb.drv
  /nix/store/y9g2yjry6z56kag9wj7bxkraq22zs2mh-purifiedLockfile.drv
  /nix/store/q5nqcq47zr488agk3jy8d983kcmpc9bz-purifiedLockfile.drv
  /nix/store/mmhlidd42cmwhmvhdfxbrgbs55ym2z31-bundler-a2343c9.drv
  /nix/store/syd9zahjj0bbk6f5as1jb0gxwckzvf1j-ruby-2.1.3-p0-bundler-2015-01-11.drv
  /nix/store/jjryl36r61vq7plfsf6hg2yi3ylvi973-bundix.drv
these paths will be fetched (86.06 MiB download, 410.73 MiB unpacked):
  /nix/store/162frgirfp5r27l7zi6rj2hi32nyhsrm-nss-cacert-3.19.2
  /nix/store/1nzhh12f5bi4axz3byf440avffnh82hr-hook
  /nix/store/25ca9s4p1zw62bqzjwd9vhfy8mjvzmqw-libssh2-1.6.0
  /nix/store/3bi8j6baxqyx7hchcnjmjp194gh3g8g9-bash-4.3-p39
  /nix/store/3ck3nmdd5a4vhhzprlm2axl8yizjld8w-groff-1.22.3
  /nix/store/4lmxmzn64slkinkd1pg6c5f7qd1fvsqh-expat-2.1.0
  /nix/store/4mwym8q9l8gfhw82yma4d8rwjgb1n1wy-xz-5.2.1
  /nix/store/6y2qbka5n8in96wbsn72yp3mj3486c83-python-2.7.10
  /nix/store/8p0cgzn4azmn36fl29kkg9x17rmic4la-gcc-4.9.3
  /nix/store/99z3lmh0cscbidgldzww3ndr2dxmmm10-linux-headers-3.12.32
  /nix/store/9xlh2rw7g388vsbnkcv5ynrbsmigs2jj-gnumake-4.1
  /nix/store/av878fzyc8z4kf7910css0vlxrapcsss-gnugrep-2.21
  /nix/store/az2scrkb88l2q09xa0g6lpbv2mh8lxjl-zlib-1.2.8
  /nix/store/barfym3f60kaps1x0xwqfb6r1rg78sn2-findutils-4.4.2
  /nix/store/c73chd7hv2ckr8133vcc82rm61qlrh59-coreutils-8.24
  /nix/store/cmq39a277siiwyynbm0vldz1l83njq35-perl-5.20.2
  /nix/store/cpiajasvm7m9qcc7ifpw716gqykn338z-patch-2.7.5
  /nix/store/d0crp812i3zw3lnr4p1yfkiipvlc3ih4-openssl-1.0.1p
  /nix/store/fgkssri28ckhjdwkgq38psn3khixf71l-git-2.4.6
  /nix/store/fv0a01g7vh095f18zi2fyp1cmm9xdjsm-attr-2.4.47
  /nix/store/garbn0cr4jb6l5pssbngp3lbw0dljjj0-ruby-2.1.3-p0
  /nix/store/hp2n1j4390b1crs4p0g959w5iygq06fv-libffi-3.2.1
  /nix/store/i97rvq5g6ij9igxwcfiiykjv0m5midc2-paxctl-0.9
  /nix/store/ippkgbiywybllav6j4i7xamccpa5xzzq-curl-7.43.0
  /nix/store/j24gxmn79r303kngrrh2fd33wbjjdr2x-pcre-8.37
  /nix/store/jax1b2pl5xck6lplf3dq51v4zv14gb73-git-2.4.6
  /nix/store/jgjda19lqfmrjl65jdy9fraz748w7iig-libyaml-0.1.6
  /nix/store/k1xk76yd7hdqy7q77hi01xjnfgj3qw3k-patchelf-0.8
  /nix/store/mjsz6y3w7yq8i9m32nrgqzzhzzrkv9w6-gawk-4.1.3
  /nix/store/mjydadnln8ra06l36sji2nv8x0c3c4bs-bzip2-1.0.6
  /nix/store/n6ml6gvzrd8jxi0bfjygkss6riifnh19-gzip-1.6
  /nix/store/p2hs2d0rwv9825nr1y885y6a12zymq90-thor-0.19.1.gem
  /nix/store/p75sm846yb0pdxziiy6982sknjynsdn9-stdenv
  /nix/store/plfxq7fii6kw51f8rmkzxj3i2b9k0kif-diffutils-3.3
  /nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21
  /nix/store/rv9y01b00imh2qa504qnaks8qk6a4r7y-acl-2.2.52
  /nix/store/sgq9xgc93bi9d0hjr7s4qncj0p7j0zdr-gnused-4.2.2
  /nix/store/vgf2mygpwkc51cqbga6i60by3s5gb8dl-binutils-2.23.1
  /nix/store/vly57vijp2qhhxwcvkpi1s51jdswbn9i-gcc-wrapper-4.9.3
  /nix/store/wmr06g7fqsh9nm3ar4mvvjn16d2bsw1z-gdbm-1.11
  /nix/store/xd5jxjsr6xrqkli57ifjxjdz226h9ix1-gnutar-1.28
  /nix/store/y8r077h8yr27z8ai7kalcl8zxgbv7drm-ncurses-5.9
  /nix/store/zg71kawb2azb6438wylhrqi7b7fzx5f4-readline-6.3p08
  /nix/store/zhrk6wz2j6fb41zl8qf7wxxrpi1cmdxw-ed-1.10
fetching path ‘/nix/store/p2hs2d0rwv9825nr1y885y6a12zymq90-thor-0.19.1.gem’...

*** Downloading ‘https://cache.nixos.org/nar/19j6f5sqzczbb041gp4lpbf3j075kaia28sf27va278h3641nlai.nar.xz’ to ‘/nix/store/p2hs2d0rwv9825nr1y885y6a12zymq90-thor-0.19.1.gem’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 89708  100 89708    0     0   122k      0 --:--:-- --:--:-- --:--:--  122k

fetching path ‘/nix/store/1nzhh12f5bi4axz3byf440avffnh82hr-hook’...

*** Downloading ‘https://cache.nixos.org/nar/0x9p9rizgdwmmavldljqn79cq66705ja245lpyxxkncy9007z976.nar.xz’ to ‘/nix/store/1nzhh12f5bi4axz3byf440avffnh82hr-hook’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   960  100   960    0     0   6584      0 --:--:-- --:--:-- --:--:--  6857

fetching path ‘/nix/store/99z3lmh0cscbidgldzww3ndr2dxmmm10-linux-headers-3.12.32’...

*** Downloading ‘https://cache.nixos.org/nar/10x1knfa7pfrx1m2jj4rnflm1qd2xr7ydc0nda16f6ynkva9abx0.nar.xz’ to ‘/nix/store/99z3lmh0cscbidgldzww3ndr2dxmmm10-linux-headers-3.12.32’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  680k  100  680k    0     0  1361k      0 --:--:-- --:--:-- --:--:-- 1369k

fetching path ‘/nix/store/162frgirfp5r27l7zi6rj2hi32nyhsrm-nss-cacert-3.19.2’...

*** Downloading ‘https://cache.nixos.org/nar/13g3sjpibqfkpd9mivs4lcp1j56qisivn1xgdw2ydqnwk16f3vqv.nar.xz’ to ‘/nix/store/162frgirfp5r27l7zi6rj2hi32nyhsrm-nss-cacert-3.19.2’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  133k  100  133k    0     0   461k      0 --:--:-- --:--:-- --:--:--  471k

fetching path ‘/nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21’...

*** Downloading ‘https://cache.nixos.org/nar/0rf0bq82v2rrlfpc4z24y26k03f7kgqgw7bca4pxfvydmg6xx506.nar.xz’ to ‘/nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 6586k  100 6586k    0     0  4541k      0  0:00:01  0:00:01 --:--:-- 4551k

fetching path ‘/nix/store/fv0a01g7vh095f18zi2fyp1cmm9xdjsm-attr-2.4.47’...

*** Downloading ‘https://cache.nixos.org/nar/1qa740rkzdvrfv46y57991y190k1yh6vkdi9026h8kkwm22ynzf1.nar.xz’ to ‘/nix/store/fv0a01g7vh095f18zi2fyp1cmm9xdjsm-attr-2.4.47’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 76868  100 76868    0     0   101k      0 --:--:-- --:--:-- --:--:--  102k

fetching path ‘/nix/store/3bi8j6baxqyx7hchcnjmjp194gh3g8g9-bash-4.3-p39’...

*** Downloading ‘https://cache.nixos.org/nar/0v801pfsj1z6i8l126qclkigyjx49l92lsrx1n911fnawp8fp59l.nar.xz’ to ‘/nix/store/3bi8j6baxqyx7hchcnjmjp194gh3g8g9-bash-4.3-p39’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 1146k  100 1146k    0     0   742k      0  0:00:01  0:00:01 --:--:--  744k

fetching path ‘/nix/store/rv9y01b00imh2qa504qnaks8qk6a4r7y-acl-2.2.52’...

*** Downloading ‘https://cache.nixos.org/nar/0xx7bsx8h5p2r5r780bdqmv172k6dam8rbvry79j0jdbwyqcb686.nar.xz’ to ‘/nix/store/rv9y01b00imh2qa504qnaks8qk6a4r7y-acl-2.2.52’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  128k  100  128k    0     0   138k      0 --:--:-- --:--:-- --:--:--  139k

fetching path ‘/nix/store/mjydadnln8ra06l36sji2nv8x0c3c4bs-bzip2-1.0.6’...

*** Downloading ‘https://cache.nixos.org/nar/1sixqq1x8sj0s9vxv1afis4pm5cy070mziyzvy2p8nrkvq2z26lz.nar.xz’ to ‘/nix/store/mjydadnln8ra06l36sji2nv8x0c3c4bs-bzip2-1.0.6’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 60684  100 60684    0     0  36398      0  0:00:01  0:00:01 --:--:-- 40375

fetching path ‘/nix/store/c73chd7hv2ckr8133vcc82rm61qlrh59-coreutils-8.24’...

*** Downloading ‘https://cache.nixos.org/nar/09sp25z8bh4597599sz0lcllzyn2219y9wzzi3br2327rzn23kl2.nar.xz’ to ‘/nix/store/c73chd7hv2ckr8133vcc82rm61qlrh59-coreutils-8.24’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 2303k  100 2303k    0     0   524k      0  0:00:04  0:00:04 --:--:--  524k

fetching path ‘/nix/store/zhrk6wz2j6fb41zl8qf7wxxrpi1cmdxw-ed-1.10’...

*** Downloading ‘https://cache.nixos.org/nar/01vli85nbkygdiyfyy078m6mhwy7chkilzgw4flpr0giizfahr5m.nar.xz’ to ‘/nix/store/zhrk6wz2j6fb41zl8qf7wxxrpi1cmdxw-ed-1.10’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 42460  100 42460    0     0  61211      0 --:--:-- --:--:-- --:--:-- 61715

fetching path ‘/nix/store/plfxq7fii6kw51f8rmkzxj3i2b9k0kif-diffutils-3.3’...

*** Downloading ‘https://cache.nixos.org/nar/07vigyd6541xz9hq53k7afgrbws45zfx8ldspk684hn26q4kklqa.nar.xz’ to ‘/nix/store/plfxq7fii6kw51f8rmkzxj3i2b9k0kif-diffutils-3.3’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  141k  100  141k    0     0   187k      0 --:--:-- --:--:-- --:--:--  188k

fetching path ‘/nix/store/4lmxmzn64slkinkd1pg6c5f7qd1fvsqh-expat-2.1.0’...

*** Downloading ‘https://cache.nixos.org/nar/0xbqmmksvsnr05x7xn834yx3i66h760d6yhk63dc7apyq3j0l0s2.nar.xz’ to ‘/nix/store/4lmxmzn64slkinkd1pg6c5f7qd1fvsqh-expat-2.1.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 77380  100 77380    0     0  88666      0 --:--:-- --:--:-- --:--:-- 88942

fetching path ‘/nix/store/barfym3f60kaps1x0xwqfb6r1rg78sn2-findutils-4.4.2’...

*** Downloading ‘https://cache.nixos.org/nar/05vyjc9wwknkvrp5zw61akzp3wxbi7dmnd6j3pcwq6rhwp8qx406.nar.xz’ to ‘/nix/store/barfym3f60kaps1x0xwqfb6r1rg78sn2-findutils-4.4.2’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  394k  100  394k    0     0   291k      0  0:00:01  0:00:01 --:--:--  367k

fetching path ‘/nix/store/mjsz6y3w7yq8i9m32nrgqzzhzzrkv9w6-gawk-4.1.3’...

*** Downloading ‘https://cache.nixos.org/nar/16i7akiwgc0qpcc3r5y7xarv2n2g5h2nlhb9hiywqbp8mn9sprsx.nar.xz’ to ‘/nix/store/mjsz6y3w7yq8i9m32nrgqzzhzzrkv9w6-gawk-4.1.3’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  832k  100  832k    0     0   642k      0  0:00:01  0:00:01 --:--:--  645k

fetching path ‘/nix/store/wmr06g7fqsh9nm3ar4mvvjn16d2bsw1z-gdbm-1.11’...

*** Downloading ‘https://cache.nixos.org/nar/12pcmrixgjnhrp23gm92s2a5845rh9d9339hvnq838fqw05c1qpd.nar.xz’ to ‘/nix/store/wmr06g7fqsh9nm3ar4mvvjn16d2bsw1z-gdbm-1.11’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  126k  100  126k    0     0   111k      0  0:00:01  0:00:01 --:--:--  112k

fetching path ‘/nix/store/9xlh2rw7g388vsbnkcv5ynrbsmigs2jj-gnumake-4.1’...

*** Downloading ‘https://cache.nixos.org/nar/0mrbs27f1jk1fwr8fzswhfi2ircyjz7l6k01ch8p3mqzgf9wd3r6.nar.xz’ to ‘/nix/store/9xlh2rw7g388vsbnkcv5ynrbsmigs2jj-gnumake-4.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  350k  100  350k    0     0   344k      0  0:00:01  0:00:01 --:--:--  345k

fetching path ‘/nix/store/sgq9xgc93bi9d0hjr7s4qncj0p7j0zdr-gnused-4.2.2’...

*** Downloading ‘https://cache.nixos.org/nar/06i0gzk9mi794ivvwrhm3cwzc3mmkkkgnb647p414k6g00i2yh3g.nar.xz’ to ‘/nix/store/sgq9xgc93bi9d0hjr7s4qncj0p7j0zdr-gnused-4.2.2’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  116k  100  116k    0     0   140k      0 --:--:-- --:--:-- --:--:--  141k

fetching path ‘/nix/store/xd5jxjsr6xrqkli57ifjxjdz226h9ix1-gnutar-1.28’...

*** Downloading ‘https://cache.nixos.org/nar/1qh8wr3dd0hw8x5klgib4f9j82zssg47vz3msaxdn0cgx9lr6m4r.nar.xz’ to ‘/nix/store/xd5jxjsr6xrqkli57ifjxjdz226h9ix1-gnutar-1.28’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  605k  100  605k    0     0   226k      0  0:00:02  0:00:02 --:--:--  226k

fetching path ‘/nix/store/n6ml6gvzrd8jxi0bfjygkss6riifnh19-gzip-1.6’...

*** Downloading ‘https://cache.nixos.org/nar/0nxry920blsgjvakp0p4j3d2wszp120v0gmqfc9614liw54wpmw3.nar.xz’ to ‘/nix/store/n6ml6gvzrd8jxi0bfjygkss6riifnh19-gzip-1.6’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 78828  100 78828    0     0  79044      0 --:--:-- --:--:-- --:--:-- 79224

fetching path ‘/nix/store/hp2n1j4390b1crs4p0g959w5iygq06fv-libffi-3.2.1’...

*** Downloading ‘https://cache.nixos.org/nar/02azdg4ns2b4y94vgscpdlpkijhpwxxy91g5nja89wv40spzssp1.nar.xz’ to ‘/nix/store/hp2n1j4390b1crs4p0g959w5iygq06fv-libffi-3.2.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 32104  100 32104    0     0  40527      0 --:--:-- --:--:-- --:--:-- 57845

fetching path ‘/nix/store/jgjda19lqfmrjl65jdy9fraz748w7iig-libyaml-0.1.6’...

*** Downloading ‘https://cache.nixos.org/nar/13v86cfd59bfahxnsjafw63b6fx1ix9mb3cd2fx2nwkk813flchy.nar.xz’ to ‘/nix/store/jgjda19lqfmrjl65jdy9fraz748w7iig-libyaml-0.1.6’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 53180  100 53180    0     0  84897      0 --:--:-- --:--:-- --:--:-- 85912

fetching path ‘/nix/store/y8r077h8yr27z8ai7kalcl8zxgbv7drm-ncurses-5.9’...

*** Downloading ‘https://cache.nixos.org/nar/15m0ffw6b9n9pxg3qk4nc8s1fgraiz6rnfs9pqgkqcskkqk8b7q1.nar.xz’ to ‘/nix/store/y8r077h8yr27z8ai7kalcl8zxgbv7drm-ncurses-5.9’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  780k  100  780k    0     0   551k      0  0:00:01  0:00:01 --:--:--  560k

fetching path ‘/nix/store/d0crp812i3zw3lnr4p1yfkiipvlc3ih4-openssl-1.0.1p’...

*** Downloading ‘https://cache.nixos.org/nar/0wb1phpakmdmclwida2hh9zndlrayzcdnqm7s06mmbvrdcqvrpvd.nar.xz’ to ‘/nix/store/d0crp812i3zw3lnr4p1yfkiipvlc3ih4-openssl-1.0.1p’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 2237k  100 2237k    0     0  1177k      0  0:00:01  0:00:01 --:--:-- 1185k

fetching path ‘/nix/store/cpiajasvm7m9qcc7ifpw716gqykn338z-patch-2.7.5’...

*** Downloading ‘https://cache.nixos.org/nar/0ddil4gihlwzkymayf09q0w2w3bcydrxq4wm3qdzgcj1almqb81x.nar.xz’ to ‘/nix/store/cpiajasvm7m9qcc7ifpw716gqykn338z-patch-2.7.5’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 85160  100 85160    0     0   132k      0 --:--:-- --:--:-- --:--:--  133k

fetching path ‘/nix/store/i97rvq5g6ij9igxwcfiiykjv0m5midc2-paxctl-0.9’...

*** Downloading ‘https://cache.nixos.org/nar/0zbg64lg4s3c8bm5zkqnicjhcyqwr8cy7vipsyng400b07dmszwa.nar.xz’ to ‘/nix/store/i97rvq5g6ij9igxwcfiiykjv0m5midc2-paxctl-0.9’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  8244  100  8244    0     0  71549      0 --:--:-- --:--:-- --:--:-- 73607

fetching path ‘/nix/store/zg71kawb2azb6438wylhrqi7b7fzx5f4-readline-6.3p08’...

*** Downloading ‘https://cache.nixos.org/nar/14ypj5njsg9k7jrsnrpdijvp8vjiyba5vpxiwql58plk5y11bn5x.nar.xz’ to ‘/nix/store/zg71kawb2azb6438wylhrqi7b7fzx5f4-readline-6.3p08’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  203k  100  203k    0     0   191k      0  0:00:01  0:00:01 --:--:--  191k

fetching path ‘/nix/store/4mwym8q9l8gfhw82yma4d8rwjgb1n1wy-xz-5.2.1’...

*** Downloading ‘https://cache.nixos.org/nar/0sg408zak9g7fpw6pqxbpz5z3xjhca48clq7kn8nd2zrid8pvjhx.nar.xz’ to ‘/nix/store/4mwym8q9l8gfhw82yma4d8rwjgb1n1wy-xz-5.2.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  193k  100  193k    0     0   152k      0  0:00:01  0:00:01 --:--:--  153k

fetching path ‘/nix/store/az2scrkb88l2q09xa0g6lpbv2mh8lxjl-zlib-1.2.8’...

*** Downloading ‘https://cache.nixos.org/nar/1181k41fb0q3glhy2zgv8x35121vfzy13hqwqdwxag4ax77cipsc.nar.xz’ to ‘/nix/store/az2scrkb88l2q09xa0g6lpbv2mh8lxjl-zlib-1.2.8’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 89096  100 89096    0     0   359k      0 --:--:-- --:--:-- --:--:--  364k

fetching path ‘/nix/store/8p0cgzn4azmn36fl29kkg9x17rmic4la-gcc-4.9.3’...

*** Downloading ‘https://cache.nixos.org/nar/1laqvi8n6296fgm6656z8qfn82fnk52kxvc6w115nsy8vs0r46qr.nar.xz’ to ‘/nix/store/8p0cgzn4azmn36fl29kkg9x17rmic4la-gcc-4.9.3’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 25.2M  100 25.2M    0     0  4307k      0  0:00:06  0:00:06 --:--:-- 5897k

fetching path ‘/nix/store/25ca9s4p1zw62bqzjwd9vhfy8mjvzmqw-libssh2-1.6.0’...

*** Downloading ‘https://cache.nixos.org/nar/15nrqbn8ifrx1nf1avc5bd93h0xfjrdawxglix1cl8qibzazl3nl.nar.xz’ to ‘/nix/store/25ca9s4p1zw62bqzjwd9vhfy8mjvzmqw-libssh2-1.6.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  163k  100  163k    0     0   183k      0 --:--:-- --:--:-- --:--:--  184k

fetching path ‘/nix/store/vgf2mygpwkc51cqbga6i60by3s5gb8dl-binutils-2.23.1’...

*** Downloading ‘https://cache.nixos.org/nar/14wsyzlmlnx50qgc9gc5cfwgask8j4nj8mp6m16zk4lg741m6ng7.nar.xz’ to ‘/nix/store/vgf2mygpwkc51cqbga6i60by3s5gb8dl-binutils-2.23.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 3619k  100 3619k    0     0  1498k      0  0:00:02  0:00:02 --:--:-- 1502k

fetching path ‘/nix/store/ippkgbiywybllav6j4i7xamccpa5xzzq-curl-7.43.0’...

*** Downloading ‘https://cache.nixos.org/nar/1lxkwijq8han6f3a200j1fg22k2wlpl6l87r5r3yfhzwd59f9vfy.nar.xz’ to ‘/nix/store/ippkgbiywybllav6j4i7xamccpa5xzzq-curl-7.43.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  660k  100  660k    0     0   553k      0  0:00:01  0:00:01 --:--:--  554k

fetching path ‘/nix/store/vly57vijp2qhhxwcvkpi1s51jdswbn9i-gcc-wrapper-4.9.3’...

*** Downloading ‘https://cache.nixos.org/nar/1d3bskxik9faixi7w4h8fjgifcjgzj7627bh6qp65x41x6ba7gv0.nar.xz’ to ‘/nix/store/vly57vijp2qhhxwcvkpi1s51jdswbn9i-gcc-wrapper-4.9.3’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  4160  100  4160    0     0   9011      0 --:--:-- --:--:-- --:--:--  9433

fetching path ‘/nix/store/k1xk76yd7hdqy7q77hi01xjnfgj3qw3k-patchelf-0.8’...

*** Downloading ‘https://cache.nixos.org/nar/128r1rlgrjzyd24nknr915k8zwllr8gck3cgl4war3vwhc1bd7v6.nar.xz’ to ‘/nix/store/k1xk76yd7hdqy7q77hi01xjnfgj3qw3k-patchelf-0.8’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 42420  100 42420    0     0  56764      0 --:--:-- --:--:-- --:--:-- 57246

fetching path ‘/nix/store/j24gxmn79r303kngrrh2fd33wbjjdr2x-pcre-8.37’...

*** Downloading ‘https://cache.nixos.org/nar/1iqsmavl1f8k2x26p123di25v6hgvcgv1parcm27mag4vf94b2m0.nar.xz’ to ‘/nix/store/j24gxmn79r303kngrrh2fd33wbjjdr2x-pcre-8.37’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  722k  100  722k    0     0   503k      0  0:00:01  0:00:01 --:--:--  507k

fetching path ‘/nix/store/cmq39a277siiwyynbm0vldz1l83njq35-perl-5.20.2’...

*** Downloading ‘https://cache.nixos.org/nar/1bk3ssacx56k4vkjq19slfvrxhgbpzxj4vvvlcf7rindqw12dlnk.nar.xz’ to ‘/nix/store/cmq39a277siiwyynbm0vldz1l83njq35-perl-5.20.2’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 12.6M  100 12.6M    0     0  2870k      0  0:00:04  0:00:04 --:--:-- 2872k

fetching path ‘/nix/store/av878fzyc8z4kf7910css0vlxrapcsss-gnugrep-2.21’...

*** Downloading ‘https://cache.nixos.org/nar/05rksjiz449kps8p3crwzhg7agzr05p3xfsycrrpy7jy01g2jv4w.nar.xz’ to ‘/nix/store/av878fzyc8z4kf7910css0vlxrapcsss-gnugrep-2.21’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  189k  100  189k    0     0   229k      0 --:--:-- --:--:-- --:--:--  229k

fetching path ‘/nix/store/3ck3nmdd5a4vhhzprlm2axl8yizjld8w-groff-1.22.3’...

*** Downloading ‘https://cache.nixos.org/nar/0yycr4f6k3v159ma7d1n0bipi9cyzpj7b7fhllmr4snv1rq0nj9r.nar.xz’ to ‘/nix/store/3ck3nmdd5a4vhhzprlm2axl8yizjld8w-groff-1.22.3’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 2470k  100 2470k    0     0  1408k      0  0:00:01  0:00:01 --:--:-- 1409k

fetching path ‘/nix/store/fgkssri28ckhjdwkgq38psn3khixf71l-git-2.4.6’...

*** Downloading ‘https://cache.nixos.org/nar/0vs0bkppsjk2k45ggqc8cl6yk6av2vdl5rccv1f0sd9s0s6bh4pa.nar.xz’ to ‘/nix/store/fgkssri28ckhjdwkgq38psn3khixf71l-git-2.4.6’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 2977k  100 2977k    0     0  1359k      0  0:00:02  0:00:02 --:--:-- 1364k

fetching path ‘/nix/store/6y2qbka5n8in96wbsn72yp3mj3486c83-python-2.7.10’...

*** Downloading ‘https://cache.nixos.org/nar/04mfq4pzwjx7fjiz9vbbccv57c1plq3w8pir8lxrjjivj0126w9y.nar.xz’ to ‘/nix/store/6y2qbka5n8in96wbsn72yp3mj3486c83-python-2.7.10’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 7419k  100 7419k    0     0  2172k      0  0:00:03  0:00:03 --:--:-- 2175k

fetching path ‘/nix/store/garbn0cr4jb6l5pssbngp3lbw0dljjj0-ruby-2.1.3-p0’...

*** Downloading ‘https://cache.nixos.org/nar/14z5vzns7amldbl9b7gs68i94yfcf3cwx7kg1n7j4min4mxggihk.nar.xz’ to ‘/nix/store/garbn0cr4jb6l5pssbngp3lbw0dljjj0-ruby-2.1.3-p0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 5951k  100 5951k    0     0  2280k      0  0:00:02  0:00:02 --:--:-- 2282k

fetching path ‘/nix/store/jax1b2pl5xck6lplf3dq51v4zv14gb73-git-2.4.6’...

*** Downloading ‘https://cache.nixos.org/nar/1xklxfclb86lj9jak28a757w797sg4bwdx0w27l74zwwvi8npgj4.nar.xz’ to ‘/nix/store/jax1b2pl5xck6lplf3dq51v4zv14gb73-git-2.4.6’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 3788k  100 3788k    0     0  1911k      0  0:00:01  0:00:01 --:--:-- 1913k

fetching path ‘/nix/store/p75sm846yb0pdxziiy6982sknjynsdn9-stdenv’...

*** Downloading ‘https://cache.nixos.org/nar/17wp13gxg5hr4vz31z330zd7lz0rxsdmq7c1vj9vwmiwxf62f4k6.nar.xz’ to ‘/nix/store/p75sm846yb0pdxziiy6982sknjynsdn9-stdenv’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  7396  100  7396    0     0  17760      0 --:--:-- --:--:-- --:--:-- 17951

building path(s) ‘/nix/store/68kpfbf6kxi16dl1pnlzd57kk5wf4s63-bundix-c879cf9’
exporting https://github.com/cstrahan/bundix.git (rev c879cf901ff8084b4c97aaacfb5ecbdb0f95cc03) into /nix/store/68kpfbf6kxi16dl1pnlzd57kk5wf4s63-bundix-c879cf9
Initialized empty Git repository in /nix/store/68kpfbf6kxi16dl1pnlzd57kk5wf4s63-bundix-c879cf9/.git/
remote: Counting objects: 25, done.        
remote: Compressing objects: 100% (23/23), done.        
remote: Total 25 (delta 0), reused 16 (delta 0), pack-reused 0        
From https://github.com/cstrahan/bundix
 * tag               v1.0.3     -> FETCH_HEAD
Switched to a new branch 'fetchgit'
git revision is c879cf901ff8084b4c97aaacfb5ecbdb0f95cc03
git human-readable version is -- none --
Commit date is 2015-04-15 19:05:08 -0400
building path(s) ‘/nix/store/60ima6a5lr9m3giyhq8q488xgkbhzi1w-bundler-a2343c9’
exporting https://github.com/bundler/bundler.git (rev a2343c9eabf5403d8ffcbca4dea33d18a60fc157) into /nix/store/60ima6a5lr9m3giyhq8q488xgkbhzi1w-bundler-a2343c9
Initialized empty Git repository in /nix/store/60ima6a5lr9m3giyhq8q488xgkbhzi1w-bundler-a2343c9/.git/
remote: Counting objects: 47042, done.        
remote: Compressing objects: 100% (184/184), done.        
remote: Total 47042 (delta 0), reused 174 (delta 0), pack-reused 46858        
Receiving objects: 100% (47042/47042), 17.72 MiB | 3.62 MiB/s, done.
Resolving deltas: 100% (25272/25272), done.
From https://github.com/bundler/bundler
 * [new branch]      0-8-stable -> origin/0-8-stable
 * [new branch]      0-9-stable -> origin/0-9-stable
 * [new branch]      1-0-stable -> origin/1-0-stable
 * [new branch]      1-1-stable -> origin/1-1-stable
 * [new branch]      1-10-stable -> origin/1-10-stable
 * [new branch]      1-2-stable -> origin/1-2-stable
 * [new branch]      1-3-stable -> origin/1-3-stable
 * [new branch]      1-5-stable -> origin/1-5-stable
 * [new branch]      1-6-stable -> origin/1-6-stable
 * [new branch]      1-7-stable -> origin/1-7-stable
 * [new branch]      1-8-stable -> origin/1-8-stable
 * [new branch]      1-9-stable -> origin/1-9-stable
 * [new branch]      1-99-dev   -> origin/1-99-dev
 * [new branch]      171        -> origin/171
 * [new branch]      2-0-dev    -> origin/2-0-dev
 * [new branch]      2-0-dev-archived -> origin/2-0-dev-archived
 * [new branch]      2813-fix-self-dependency-bug -> origin/2813-fix-self-dependency-bug
 * [new branch]      auto       -> origin/auto
 * [new branch]      autobundle -> origin/autobundle
 * [new branch]      checksum   -> origin/checksum
 * [new branch]      dont_run_git_commands_during_runtime -> origin/dont_run_git_commands_during_runtime
 * [new branch]      execless   -> origin/execless
 * [new branch]      fetchers_fetchers_everywhere -> origin/fetchers_fetchers_everywhere
 * [new branch]      fix-backtracking-from-child -> origin/fix-backtracking-from-child
 * [new branch]      fix-bug-with-bundle-cache-erroring -> origin/fix-bug-with-bundle-cache-erroring
 * [new branch]      fix-thread-safety-parallel-install -> origin/fix-thread-safety-parallel-install
 * [new branch]      fix-worker-cleanup-error -> origin/fix-worker-cleanup-error
 * [new branch]      fix-worker-index-jruby -> origin/fix-worker-index-jruby
 * [new branch]      fix_missing_gem_dir -> origin/fix_missing_gem_dir
 * [new branch]      gem_tasks  -> origin/gem_tasks
 * [new branch]      gemfile_hashing -> origin/gemfile_hashing
 * [new branch]      gh-pages   -> origin/gh-pages
 * [new branch]      issue-3671 -> origin/issue-3671
 * [new branch]      make-paralle-fetch-jruby -> origin/make-paralle-fetch-jruby
 * [new branch]      master     -> origin/master
 * [new branch]      molinillo  -> origin/molinillo
 * [new branch]      new-index  -> origin/new-index
 * [new branch]      old-gem-version -> origin/old-gem-version
 * [new branch]      parallel_threads -> origin/parallel_threads
 * [new branch]      platforms  -> origin/platforms
 * [new branch]      refactor-resolver -> origin/refactor-resolver
 * [new branch]      removing_the_spec_gil -> origin/removing_the_spec_gil
 * [new branch]      retry_network -> origin/retry_network
 * [new branch]      rgb-manpage-additions -> origin/rgb-manpage-additions
 * [new branch]      rubygems22_exts -> origin/rubygems22_exts
 * [new branch]      seg-enforce-expect-err -> origin/seg-enforce-expect-err
 * [new branch]      seg-new-index-fetchers -> origin/seg-new-index-fetchers
 * [new branch]      seg-resolver-error-formatting -> origin/seg-resolver-error-formatting
 * [new branch]      segseparate-lockfile-sources -> origin/segseparate-lockfile-sources
 * [new branch]      sources    -> origin/sources
 * [new branch]      test_default_gems -> origin/test_default_gems
 * [new branch]      travis-docker -> origin/travis-docker
 * [new branch]      travis-new-setup -> origin/travis-new-setup
 * [new branch]      unsupported_sources -> origin/unsupported_sources
 * [new branch]      user_agent -> origin/user_agent
 * [new branch]      user_agent2 -> origin/user_agent2
 * [new tag]         v1.1.5     -> v1.1.5
 * [new tag]         v1.2.5     -> v1.2.5
 * [new tag]         v1.6.9     -> v1.6.9
 * [new tag]         v1.9.10    -> v1.9.10
 * [new tag]         0.3.1      -> 0.3.1
 * [new tag]         0.4.0      -> 0.4.0
 * [new tag]         0.4.1      -> 0.4.1
 * [new tag]         0.5.0      -> 0.5.0
 * [new tag]         0.6.0      -> 0.6.0
 * [new tag]         0.7.0      -> 0.7.0
 * [new tag]         0.7.2      -> 0.7.2
 * [new tag]         0.8.0      -> 0.8.0
 * [new tag]         0.8.2      -> 0.8.2
 * [new tag]         0.8.5      -> 0.8.5
 * [new tag]         0.9.10     -> 0.9.10
 * [new tag]         0.9.11     -> 0.9.11
 * [new tag]         0.9.12     -> 0.9.12
 * [new tag]         0.9.13     -> 0.9.13
 * [new tag]         0.9.14     -> 0.9.14
 * [new tag]         0.9.15     -> 0.9.15
 * [new tag]         0.9.16     -> 0.9.16
 * [new tag]         0.9.17     -> 0.9.17
 * [new tag]         0.9.18     -> 0.9.18
 * [new tag]         0.9.19     -> 0.9.19
 * [new tag]         0.9.20     -> 0.9.20
 * [new tag]         0.9.21     -> 0.9.21
 * [new tag]         0.9.22     -> 0.9.22
 * [new tag]         0.9.23     -> 0.9.23
 * [new tag]         0.9.24     -> 0.9.24
 * [new tag]         0.9.25     -> 0.9.25
 * [new tag]         0.9.26     -> 0.9.26
 * [new tag]         0.9.3      -> 0.9.3
 * [new tag]         0.9.4      -> 0.9.4
 * [new tag]         0.9.5      -> 0.9.5
 * [new tag]         0.9.6      -> 0.9.6
 * [new tag]         0.9.7      -> 0.9.7
 * [new tag]         0.9.8      -> 0.9.8
 * [new tag]         0.9.9      -> 0.9.9
 * [new tag]         1.0.0      -> 1.0.0
 * [new tag]         1.0.0.beta.1 -> 1.0.0.beta.1
 * [new tag]         1.0.0.beta.10 -> 1.0.0.beta.10
 * [new tag]         1.0.0.beta.2 -> 1.0.0.beta.2
 * [new tag]         1.0.0.beta.3 -> 1.0.0.beta.3
 * [new tag]         1.0.0.beta.4 -> 1.0.0.beta.4
 * [new tag]         1.0.0.beta.5 -> 1.0.0.beta.5
 * [new tag]         1.0.0.beta.6 -> 1.0.0.beta.6
 * [new tag]         1.0.0.beta.7 -> 1.0.0.beta.7
 * [new tag]         1.0.0.beta.8 -> 1.0.0.beta.8
 * [new tag]         1.0.0.beta.9 -> 1.0.0.beta.9
 * [new tag]         1.0.0.rc.1 -> 1.0.0.rc.1
 * [new tag]         1.0.0.rc.2 -> 1.0.0.rc.2
 * [new tag]         1.0.0.rc.3 -> 1.0.0.rc.3
 * [new tag]         1.0.0.rc.4 -> 1.0.0.rc.4
 * [new tag]         1.0.0.rc.5 -> 1.0.0.rc.5
 * [new tag]         1.0.0.rc.6 -> 1.0.0.rc.6
 * [new tag]         v0.9.0     -> v0.9.0
 * [new tag]         v0.9.0.pre3 -> v0.9.0.pre3
 * [new tag]         v0.9.0.pre4 -> v0.9.0.pre4
 * [new tag]         v0.9.0.pre5 -> v0.9.0.pre5
 * [new tag]         v1.0.0     -> v1.0.0
 * [new tag]         v1.0.1     -> v1.0.1
 * [new tag]         v1.0.10    -> v1.0.10
 * [new tag]         v1.0.11    -> v1.0.11
 * [new tag]         v1.0.12    -> v1.0.12
 * [new tag]         v1.0.13    -> v1.0.13
 * [new tag]         v1.0.14    -> v1.0.14
 * [new tag]         v1.0.15    -> v1.0.15
 * [new tag]         v1.0.16    -> v1.0.16
 * [new tag]         v1.0.17    -> v1.0.17
 * [new tag]         v1.0.18    -> v1.0.18
 * [new tag]         v1.0.19.rc -> v1.0.19.rc
 * [new tag]         v1.0.2     -> v1.0.2
 * [new tag]         v1.0.20    -> v1.0.20
 * [new tag]         v1.0.20.rc -> v1.0.20.rc
 * [new tag]         v1.0.21    -> v1.0.21
 * [new tag]         v1.0.21.rc -> v1.0.21.rc
 * [new tag]         v1.0.22    -> v1.0.22
 * [new tag]         v1.0.3     -> v1.0.3
 * [new tag]         v1.0.4     -> v1.0.4
 * [new tag]         v1.0.5     -> v1.0.5
 * [new tag]         v1.0.6     -> v1.0.6
 * [new tag]         v1.0.7     -> v1.0.7
 * [new tag]         v1.0.8     -> v1.0.8
 * [new tag]         v1.0.9     -> v1.0.9
 * [new tag]         v1.1.0     -> v1.1.0
 * [new tag]         v1.1.1     -> v1.1.1
 * [new tag]         v1.1.2     -> v1.1.2
 * [new tag]         v1.1.3     -> v1.1.3
 * [new tag]         v1.1.pre   -> v1.1.pre
 * [new tag]         v1.1.pre.1 -> v1.1.pre.1
 * [new tag]         v1.1.pre.10 -> v1.1.pre.10
 * [new tag]         v1.1.pre.2 -> v1.1.pre.2
 * [new tag]         v1.1.pre.3 -> v1.1.pre.3
 * [new tag]         v1.1.pre.4 -> v1.1.pre.4
 * [new tag]         v1.1.pre.5 -> v1.1.pre.5
 * [new tag]         v1.1.pre.6 -> v1.1.pre.6
 * [new tag]         v1.1.pre.7 -> v1.1.pre.7
 * [new tag]         v1.1.pre.8 -> v1.1.pre.8
 * [new tag]         v1.1.pre.9 -> v1.1.pre.9
 * [new tag]         v1.1.rc    -> v1.1.rc
 * [new tag]         v1.1.rc.2  -> v1.1.rc.2
 * [new tag]         v1.1.rc.3  -> v1.1.rc.3
 * [new tag]         v1.1.rc.4  -> v1.1.rc.4
 * [new tag]         v1.1.rc.5  -> v1.1.rc.5
 * [new tag]         v1.1.rc.6  -> v1.1.rc.6
 * [new tag]         v1.1.rc.7  -> v1.1.rc.7
 * [new tag]         v1.1.rc.8  -> v1.1.rc.8
 * [new tag]         v1.10.0    -> v1.10.0
 * [new tag]         v1.10.0.pre -> v1.10.0.pre
 * [new tag]         v1.10.0.pre.1 -> v1.10.0.pre.1
 * [new tag]         v1.10.0.pre.2 -> v1.10.0.pre.2
 * [new tag]         v1.10.0.rc -> v1.10.0.rc
 * [new tag]         v1.10.1    -> v1.10.1
 * [new tag]         v1.10.2    -> v1.10.2
 * [new tag]         v1.10.3    -> v1.10.3
 * [new tag]         v1.10.4    -> v1.10.4
 * [new tag]         v1.10.5    -> v1.10.5
 * [new tag]         v1.10.6    -> v1.10.6
 * [new tag]         v1.2.0     -> v1.2.0
 * [new tag]         v1.2.0.pre -> v1.2.0.pre
 * [new tag]         v1.2.0.pre.1 -> v1.2.0.pre.1
 * [new tag]         v1.2.0.rc  -> v1.2.0.rc
 * [new tag]         v1.2.0.rc.2 -> v1.2.0.rc.2
 * [new tag]         v1.2.1     -> v1.2.1
 * [new tag]         v1.2.2     -> v1.2.2
 * [new tag]         v1.2.3     -> v1.2.3
 * [new tag]         v1.2.4     -> v1.2.4
 * [new tag]         v1.3.0     -> v1.3.0
 * [new tag]         v1.3.0.pre -> v1.3.0.pre
 * [new tag]         v1.3.0.pre.2 -> v1.3.0.pre.2
 * [new tag]         v1.3.0.pre.3 -> v1.3.0.pre.3
 * [new tag]         v1.3.0.pre.4 -> v1.3.0.pre.4
 * [new tag]         v1.3.0.pre.5 -> v1.3.0.pre.5
 * [new tag]         v1.3.0.pre.6 -> v1.3.0.pre.6
 * [new tag]         v1.3.0.pre.7 -> v1.3.0.pre.7
 * [new tag]         v1.3.0.pre.8 -> v1.3.0.pre.8
 * [new tag]         v1.3.1     -> v1.3.1
 * [new tag]         v1.3.2     -> v1.3.2
 * [new tag]         v1.3.3     -> v1.3.3
 * [new tag]         v1.3.4     -> v1.3.4
 * [new tag]         v1.3.5     -> v1.3.5
 * [new tag]         v1.3.6     -> v1.3.6
 * [new tag]         v1.4.0.pre.1 -> v1.4.0.pre.1
 * [new tag]         v1.4.0.pre.2 -> v1.4.0.pre.2
 * [new tag]         v1.4.0.rc.1 -> v1.4.0.rc.1
 * [new tag]         v1.5.0     -> v1.5.0
 * [new tag]         v1.5.0.rc.1 -> v1.5.0.rc.1
 * [new tag]         v1.5.0.rc.2 -> v1.5.0.rc.2
 * [new tag]         v1.5.1     -> v1.5.1
 * [new tag]         v1.5.2     -> v1.5.2
 * [new tag]         v1.5.3     -> v1.5.3
 * [new tag]         v1.6.0     -> v1.6.0
 * [new tag]         v1.6.0.pre.1 -> v1.6.0.pre.1
 * [new tag]         v1.6.0.pre.2 -> v1.6.0.pre.2
 * [new tag]         v1.6.0.rc  -> v1.6.0.rc
 * [new tag]         v1.6.0.rc2 -> v1.6.0.rc2
 * [new tag]         v1.6.1     -> v1.6.1
 * [new tag]         v1.6.2     -> v1.6.2
 * [new tag]         v1.6.3     -> v1.6.3
 * [new tag]         v1.6.4     -> v1.6.4
 * [new tag]         v1.6.5     -> v1.6.5
 * [new tag]         v1.6.6     -> v1.6.6
 * [new tag]         v1.6.7     -> v1.6.7
 * [new tag]         v1.6.8     -> v1.6.8
 * [new tag]         v1.7.0     -> v1.7.0
 * [new tag]         v1.7.1     -> v1.7.1
 * [new tag]         v1.7.1.pre -> v1.7.1.pre
 * [new tag]         v1.7.1.pre.2 -> v1.7.1.pre.2
 * [new tag]         v1.7.1.pre.3 -> v1.7.1.pre.3
 * [new tag]         v1.7.10    -> v1.7.10
 * [new tag]         v1.7.11    -> v1.7.11
 * [new tag]         v1.7.12    -> v1.7.12
 * [new tag]         v1.7.13    -> v1.7.13
 * [new tag]         v1.7.14    -> v1.7.14
 * [new tag]         v1.7.15    -> v1.7.15
 * [new tag]         v1.7.2     -> v1.7.2
 * [new tag]         v1.7.3     -> v1.7.3
 * [new tag]         v1.7.4     -> v1.7.4
 * [new tag]         v1.7.5     -> v1.7.5
 * [new tag]         v1.7.6     -> v1.7.6
 * [new tag]         v1.7.7     -> v1.7.7
 * [new tag]         v1.7.8     -> v1.7.8
 * [new tag]         v1.7.9     -> v1.7.9
 * [new tag]         v1.8.0     -> v1.8.0
 * [new tag]         v1.8.0.pre -> v1.8.0.pre
 * [new tag]         v1.8.1     -> v1.8.1
 * [new tag]         v1.8.2     -> v1.8.2
 * [new tag]         v1.8.3     -> v1.8.3
 * [new tag]         v1.8.4     -> v1.8.4
 * [new tag]         v1.8.5     -> v1.8.5
 * [new tag]         v1.8.6     -> v1.8.6
 * [new tag]         v1.8.7     -> v1.8.7
 * [new tag]         v1.8.8     -> v1.8.8
 * [new tag]         v1.8.9     -> v1.8.9
 * [new tag]         v1.9.0     -> v1.9.0
 * [new tag]         v1.9.0.pre -> v1.9.0.pre
 * [new tag]         v1.9.0.pre.1 -> v1.9.0.pre.1
 * [new tag]         v1.9.0.rc  -> v1.9.0.rc
 * [new tag]         v1.9.1     -> v1.9.1
 * [new tag]         v1.9.2     -> v1.9.2
 * [new tag]         v1.9.3     -> v1.9.3
 * [new tag]         v1.9.4     -> v1.9.4
 * [new tag]         v1.9.5     -> v1.9.5
 * [new tag]         v1.9.6     -> v1.9.6
 * [new tag]         v1.9.7     -> v1.9.7
 * [new tag]         v1.9.8     -> v1.9.8
 * [new tag]         v1.9.9     -> v1.9.9
Switched to a new branch 'fetchgit'
git revision is a2343c9eabf5403d8ffcbca4dea33d18a60fc157
git human-readable version is v1.7.9-390-ga2343c9
Commit date is 2015-01-11 17:25:27 -0800
Deleted remote-tracking branch origin/0-8-stable (was 74de75e).
Deleted remote-tracking branch origin/0-9-stable (was 6b60c60).
Deleted remote-tracking branch origin/1-0-stable (was 43a74f9).
Deleted remote-tracking branch origin/1-1-stable (was bbce585).
Deleted remote-tracking branch origin/1-10-stable (was 1131091).
Deleted remote-tracking branch origin/1-2-stable (was 50ce456).
Deleted remote-tracking branch origin/1-3-stable (was 2df02a3).
Deleted remote-tracking branch origin/1-5-stable (was 7235f9e).
Deleted remote-tracking branch origin/1-6-stable (was 7e67be5).
Deleted remote-tracking branch origin/1-7-stable (was 26cb8f8).
Deleted remote-tracking branch origin/1-8-stable (was e10618f).
Deleted remote-tracking branch origin/1-9-stable (was 0aec2b1).
Deleted remote-tracking branch origin/1-99-dev (was 317baea).
Deleted remote-tracking branch origin/171 (was ef9e90f).
Deleted remote-tracking branch origin/2-0-dev (was 58e103d).
Deleted remote-tracking branch origin/2-0-dev-archived (was b909438).
Deleted remote-tracking branch origin/2813-fix-self-dependency-bug (was b88481e).
Deleted remote-tracking branch origin/auto (was d29c5e7).
Deleted remote-tracking branch origin/autobundle (was 7cec62a).
Deleted remote-tracking branch origin/checksum (was 7dd7e49).
Deleted remote-tracking branch origin/dont_run_git_commands_during_runtime (was eaa91b9).
Deleted remote-tracking branch origin/execless (was 8bbd5b7).
Deleted remote-tracking branch origin/fetchers_fetchers_everywhere (was 20f628c).
Deleted remote-tracking branch origin/fix-backtracking-from-child (was 7a98d5d).
Deleted remote-tracking branch origin/fix-bug-with-bundle-cache-erroring (was a4ee812).
Deleted remote-tracking branch origin/fix-thread-safety-parallel-install (was 487862b).
Deleted remote-tracking branch origin/fix-worker-cleanup-error (was b6f0a56).
Deleted remote-tracking branch origin/fix-worker-index-jruby (was d4fb9f9).
Deleted remote-tracking branch origin/fix_missing_gem_dir (was 2f62ac5).
Deleted remote-tracking branch origin/gem_tasks (was a3c2fd8).
Deleted remote-tracking branch origin/gemfile_hashing (was 3d88ab9).
Deleted remote-tracking branch origin/gh-pages (was 6d2c016).
Deleted remote-tracking branch origin/issue-3671 (was 9ed886f).
Deleted remote-tracking branch origin/make-paralle-fetch-jruby (was 57d8890).
Deleted remote-tracking branch origin/master (was e650cd4).
Deleted remote-tracking branch origin/molinillo (was 178247b).
Deleted remote-tracking branch origin/new-index (was aaad341).
Deleted remote-tracking branch origin/old-gem-version (was 5df697b).
Deleted remote-tracking branch origin/parallel_threads (was b1e7b7b).
Deleted remote-tracking branch origin/platforms (was c3b003c).
Deleted remote-tracking branch origin/refactor-resolver (was 1c121ea).
Deleted remote-tracking branch origin/removing_the_spec_gil (was 5b7f695).
Deleted remote-tracking branch origin/retry_network (was 833b69c).
Deleted remote-tracking branch origin/rgb-manpage-additions (was 6cefe6f).
Deleted remote-tracking branch origin/rubygems22_exts (was 9007c94).
Deleted remote-tracking branch origin/seg-enforce-expect-err (was 2efe631).
Deleted remote-tracking branch origin/seg-new-index-fetchers (was e3f013c).
Deleted remote-tracking branch origin/seg-resolver-error-formatting (was 0163e21).
Deleted remote-tracking branch origin/segseparate-lockfile-sources (was ec289da).
Deleted remote-tracking branch origin/sources (was eefe9c6).
Deleted remote-tracking branch origin/test_default_gems (was e2cf0b1).
Deleted remote-tracking branch origin/travis-docker (was f426548).
Deleted remote-tracking branch origin/travis-new-setup (was fbf2374).
Deleted remote-tracking branch origin/unsupported_sources (was 39e7f6e).
Deleted remote-tracking branch origin/user_agent (was 8b1d376).
Deleted remote-tracking branch origin/user_agent2 (was 2441ff1).
Deleted tag 'v1.10.0' (was b0cd4c6)
Deleted tag 'v1.10.0.pre' (was fdbf44b)
Deleted tag 'v1.10.0.pre.1' (was 2ba9dad)
Deleted tag 'v1.10.0.pre.2' (was 2c19e41)
Deleted tag 'v1.10.0.rc' (was 79b973e)
Deleted tag 'v1.10.1' (was 68a0808)
Deleted tag 'v1.10.2' (was 4b257c7)
Deleted tag 'v1.10.3' (was fccd113)
Deleted tag 'v1.10.4' (was 729b008)
Deleted tag 'v1.10.5' (was fc32d6a)
Deleted tag 'v1.10.6' (was bed96cb)
Deleted tag 'v1.8.0' (was 25e30aa)
Deleted tag 'v1.8.0.pre' (was 3930ccc)
Deleted tag 'v1.8.1' (was 12edaff)
Deleted tag 'v1.8.2' (was 629365b)
Deleted tag 'v1.8.3' (was 86fbeb7)
Deleted tag 'v1.8.4' (was 047c935)
Deleted tag 'v1.8.5' (was 94abab8)
Deleted tag 'v1.8.6' (was 8bc00cb)
Deleted tag 'v1.8.7' (was 5247b43)
Deleted tag 'v1.8.8' (was 72a0f2c)
Deleted tag 'v1.8.9' (was cddab74)
Deleted tag 'v1.9.0' (was 34922d2)
Deleted tag 'v1.9.0.pre' (was 8765197)
Deleted tag 'v1.9.0.pre.1' (was b49e03c)
Deleted tag 'v1.9.0.rc' (was 554f40e)
Deleted tag 'v1.9.1' (was a4bc7ec)
Deleted tag 'v1.9.10' (was 25d45a7)
Deleted tag 'v1.9.2' (was 6373035)
Deleted tag 'v1.9.3' (was 9421a08)
Deleted tag 'v1.9.4' (was c52f49f)
Deleted tag 'v1.9.5' (was 2f0654a)
Deleted tag 'v1.9.6' (was b27e814)
Deleted tag 'v1.9.7' (was 8e3abbb)
Deleted tag 'v1.9.8' (was 86982a6)
Deleted tag 'v1.9.9' (was bf1239b)
output path ‘/nix/store/60ima6a5lr9m3giyhq8q488xgkbhzi1w-bundler-a2343c9’ should have r:sha256 hash ‘1vzm21fc37w89psxfk2fzi64zyb3gyhzr9smd6jk2r2kvgp6d38b’, instead has ‘1mvyy6ic41m4f56n1026pz9igbryq11mkj3b4hyr0v1siv4r95c4’
building path(s) ‘/nix/store/qvgbhrjbcz69vcy4shxg6a00zw4a2igc-json2rb’
cannot build derivation ‘/nix/store/syd9zahjj0bbk6f5as1jb0gxwckzvf1j-ruby-2.1.3-p0-bundler-2015-01-11.drv’: 1 dependencies couldn't be built
killing process 19971
cannot build derivation ‘/nix/store/jjryl36r61vq7plfsf6hg2yi3ylvi973-bundix.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/jjryl36r61vq7plfsf6hg2yi3ylvi973-bundix.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9005
