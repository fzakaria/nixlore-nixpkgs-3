From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocl-icd does not build on macOS
Date: Tue, 26 Dec 2017 13:02:57 +0000
Message-ID: <33073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33073
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
 
The initial problem is

```
nix-shell -p python36Packages.Theano 
error: Package ‘python3.6-libgpuarray-0.6.9’ in /nix/store/02jckf3n6rxjnz9dfw0ad8afs85m0hna-nixpkgs-18.03pre122117.14df60d0db9/nixpkgs/pkgs/development/python-modules/libgpuarray/default.nix:76 is not supported on ‘x86_64-darwin’, refusing to evaluate.
```

Making the following changes

```
modified   pkgs/development/libraries/ocl-icd/default.nix
@@ -19,6 +19,6 @@ stdenv.mkDerivation rec {
     description = "OpenCL ICD Loader";
     homepage    = https://forge.imag.fr/projects/ocl-icd/;
     license     = licenses.bsd2;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
modified   pkgs/development/libraries/science/math/clblas/default.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.asl20;
     maintainers = with maintainers; [ artuuge ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 
 }
modified   pkgs/development/python-modules/libgpuarray/default.nix
@@ -76,7 +76,7 @@ buildPythonPackage rec {
     description = "Library to manipulate tensors on GPU.";
     license = licenses.free;
     maintainers = with maintainers; [ artuuge ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 
 }
```

results in a compiler error

```
nix-shell -p python36Packages.Theano -I nixpkgs=~/nixpkgs
these derivations will be built:
  /nix/store/66nb0njgqksfyz72bcyxizgaqv0h0107-ocl-icd-2.2.10.drv
  /nix/store/4abh0h0k58g312ckava9804b8ckzsk1j-clblas-2.12.drv
  /nix/store/0azbkawd0g29rk0yjqwf0qxacd2aprpb-python3.6-libgpuarray-0.6.9.drv
  /nix/store/p27pj37ww9ajlq0zxn384wyrd6b2hbll-g++.drv
  /nix/store/apadbpbbc6gfxzqpbam62bydqs8vxynz-python3.6-Theano-0.9.0.drv
these paths will be fetched (293.65 MiB download, 1605.73 MiB unpacked):
  /nix/store/02y76k8f1pj6dq2brwbf26cpzx0hfnzm-xz-5.2.3-bin
  /nix/store/05jkjd693hyp4idai91cwmzwycczfd4i-diffutils-3.6
  /nix/store/0a7mdz5pi9pvdsrk1g7nmqg206wvnkp5-gettext-0.19.8
  /nix/store/0g59f3cx8pgz43bdhccr4brlv436zdjq-ocl-icd-2.2.10.tar.gz
  /nix/store/12cdx4p2n0m95qx0wy73mszgfg78z4vp-boost-1.65.1
  /nix/store/16zwff4lgnfn8pfhh4z2hsfb5jmypg1m-bzip2-1.0.6.0.1
  /nix/store/2h4zfw7n907az0hmvhd9n52v218bln2f-python-2.7.14
  /nix/store/2hwgmqbvp9yr3g9bvxwqaar5bc5xvw9n-configd-osx-10.8.5
  /nix/store/30h86p0x12am40i2xlbhzirxy6x75yq3-ed-1.14.2
  /nix/store/4cvfxz3h7q6jbj7cm3mxcr9qm998hp55-ncurses-5.9-dev
  /nix/store/4f5vbn3d0gmmyw1h2lafiysnjac18v5x-CF-osx-10.10.5
  /nix/store/4ffpa8xh8dibjcnlmfhj76l169xbac5x-stdenv-darwin
  /nix/store/4i4r2l5x57820701g2715hcnfcrhchmj-openssl-1.0.2n-dev
  /nix/store/4lc86gg30f0y90jd6jqyyh0ah8sxhcmg-libX11-1.6.5
  /nix/store/500kvqbs1kbkcd7afbs6xd7ca2mf4y9y-python3.6-six-1.11.0
  /nix/store/538v3dc5js1g2bs8zhg9kjvyxrsipzg7-apple-framework-OpenGL
  /nix/store/55nlilzsardh0vqlfr24483my0lahb8r-gzip-1.8
  /nix/store/5g1cvixic30ihkb9inc9kavml0ka06xx-cctools-binutils-darwin
  /nix/store/5iri1yyvn020jzljhfri95i6rmwzaz8x-gcc-6.4.0-lib
  /nix/store/61plv8rx9jvjzk8awp7cxv42gy4g41a6-clang-wrapper-4.0.1
  /nix/store/7azzh6halm1x870jsr8jxswfi1slv3sl-libssh2-1.8.0
  /nix/store/7dc19cgm1nn64q86w1yfj7cdf1p4p7zm-expat-2.2.5
  /nix/store/7dcqr14842hnsby1k1769p15vzlbyja1-source
  /nix/store/7r5mrc8m2kfm2dl1ryv1l5pjqlsqprm7-gmp-6.1.2
  /nix/store/80w6gjxb98dfrvxj4d7climx6wnz2hx0-gnused-4.4
  /nix/store/8121g71248csyy5c5d9n3ga0fa02xs91-llvm-4.0.1-lib
  /nix/store/8bzqpmr4jz20gp8q1m07a5szsyavikcj-cctools-binutils-darwin-wrapper
  /nix/store/8iv3qz55azg05ylqz5jj0jh8xvnsfgsh-python3.6-Mako-1.0.4
  /nix/store/8nfdr2cm40w09him958g1isrwdafc24m-gfortran-6.4.0-lib
  /nix/store/8scmzasngp3kw0qd9iswyfgckl3c7512-libarchive-3.3.2-lib
  /nix/store/8x1rb0lgj5i60hv0dgh5ix0dl6vsn0md-gfortran-wrapper-6.4.0
  /nix/store/8yj34q10hbn5n290kbs1lv3337pgad78-openssl-1.0.2n
  /nix/store/92lbamiwas2ajwlz8a0jfl59lvardz79-clang-4.0.1
  /nix/store/9vpq5wm8fd8177cpfx6vlvqfrk7kb7aw-libiconv-osx-10.11.6
  /nix/store/9wcmv7lsnkdcqsckcdblkl8nddy7kg3j-boost-1.65.1-dev
  /nix/store/9wyqmabhqlr399xvga704mrdwjlp1cqa-bzip2-1.0.6.0.1-bin
  /nix/store/a2sbppkyciv0w39f76q20sajwflclk1i-source
  /nix/store/a54w9gf81x90lcq7907bm9wnqsys60a4-libunwind-osx-10.11.6
  /nix/store/a97v49xn768pwnxw0jr0wm4c89q7vjh6-python3.6-nose-1.3.7
  /nix/store/akvz95nj47qmx4mk288w685dz1bg7dgp-gnumake-4.2.1
  /nix/store/bgvk02qlhr62asdfkhh5p1wnd7p6qb5i-python3.6-numpy-1.13.3
  /nix/store/bj0qx4cz60b2pdfpwhixzqjdqsgcpsvf-zlib-1.2.11-dev
  /nix/store/bwin4ynjf9jbmv8fa5kh6nxa1jxc4ywl-cctools-binutils-darwin-wrapper
  /nix/store/c9a94gv8mlinlq86idsp3q7nvzsqf6z0-Theano-0.9.0.tar.gz
  /nix/store/ci1svxd1wn12hlfw8lkab75zjvnryg78-cctools-binutils-darwin
  /nix/store/cpchvd0ynp30ihkn85izf8xcr2mw9qah-libXext-1.3.3
  /nix/store/cqa92a7lq6affdfwskgl0k9i5m1kvxkn-libc++abi-4.0.1
  /nix/store/cw65xsss0207hfyiqir6ddwbb1nnmy5s-python3-3.6.3
  /nix/store/f28h9qgxssx24d1n8apd0si73vqz7xh7-libiconv-osx-10.11.6
  /nix/store/fkv71zb5cqz8c427j3cwwkwbin9w182g-libffi-3.2.1-dev
  /nix/store/flcnc4b99h8znal2mh78889wah9kxpsm-libffi-3.2.1
  /nix/store/fwklig0wxkqa4h43j7j8qk904mff677r-cctools-port-895
  /nix/store/fxpln82wwfalhcd7saaibspnzl6hagkm-hook
  /nix/store/gff84d2ak3sjqzb23gh8sciv6vxk38kq-hook
  /nix/store/gifgxzrcck9s918xagm9vqmhcas40d7k-gnutar-1.29
  /nix/store/gms9y6zlzna5f2zhv3r15ibfm96wi80r-cctools-port-895
  /nix/store/gq581dfhxgk6qj99d55d2462sj4wxzxs-perl-5.24.3
  /nix/store/gylibq0hibyl3raqy3f90ny4lkwhmgav-adv_cmds-osx-10.5.8-ps
  /nix/store/h7hipm2yxyzxaigms966rbm89m0qfny4-libc++-4.0.1
  /nix/store/h9y6z1hprv0rw0h4k34i1fs80lhp5v6p-zlib-1.2.11
  /nix/store/hgaxirm3zf7yl70wazby2lcdik8q2qn3-bash-4.4-p12-info
  /nix/store/hgmk9bqk95r832rlb14jrvy4z8kd4ic7-mpfr-3.1.3
  /nix/store/hiv85an0qyzj6ps88f5pvkbbdj8238nj-bash-4.4-p12
  /nix/store/i0mzw72vsq9a5lmld9zssg4bcp820ylm-cmake-3.9.6
  /nix/store/imk7znwmgcg2rs4rljiz6cvlfw9jc6bk-llvm-4.0.1
  /nix/store/jfnja08gy0c83j0i0l62r8hg09i1flh6-python3.6-Cython-0.27.3
  /nix/store/k1wydy9va15wfkf7kscid6zfwa5y27z4-python3.6-coverage-4.4.2
  /nix/store/l5jqd222mh37ky4rivcjd9lpk322hfhv-sqlite-3.21.0
  /nix/store/l5sszbdq6czlbgb5dh3s0abv6vmwvp8s-opencl-headers-2.1-2016-11-29
  /nix/store/laydnc0lxkd5yj6jr9s6zjsgyp8j6jr3-blas-3.7.1
  /nix/store/ljqlxklq0byh11cvkajms8fcrg6ggl8j-expand-response-params
  /nix/store/lsmpsz87p0d67xn1ah4xkw2gjrx3ahic-gcc-6.4.0
  /nix/store/lvzr18f193cyhz5qkx3jlbzxbygm50sb-libxcb-1.12
  /nix/store/lx0sj40vrgmabwsd2w4blbwyiwicd82p-gettext-0.19.8
  /nix/store/m1jqczxx1hfqiyhsa2xjjkksd6s7r9a6-libXdmcp-1.1.2
  /nix/store/m5fp5qahgjk1dj0aqls0pjw8vfnjah0v-findutils-4.6.0
  /nix/store/m94dx1avfswz5i1fglnpy6b4vv9180sn-gawk-4.2.0
  /nix/store/ma5ycdii4s8inq939y0c4izldgwlgfr4-xz-5.2.3
  /nix/store/mbipsgr9szwqpcriswn4r4dndgbkad1w-openblas-0.2.20
  /nix/store/mmdlfr5yl30hglb5fqch16hrksz6mgia-python3.6-markupsafe-1.0
  /nix/store/n1s6lwr3s0zkv6w8m8aiknk4y6d50l5p-curl-7.57.0
  /nix/store/nap0lg6bl691gh9wars1scw8qvbq875d-ICU-osx-10.10.5
  /nix/store/naqkzg617irnxzxq84jskczbc6544l5j-Libsystem-osx-10.11.6
  /nix/store/ndsv1isl9zkzkw56q4l71x51hrbgn7y1-stdenv-darwin
  /nix/store/nk5b5ks6vdplcwn4grs7qd5pdf35viqn-ncurses-5.9
  /nix/store/nrz73afaldnfi0xabvrhfi2rha903ql9-mesa-8.0.5
  /nix/store/p1c1xx2711sxbsb1xb2vngrgbffdsbwn-libXau-1.0.8
  /nix/store/p9ly1j40b5z33iir8jhpvgh2mxcrwlsm-objc4-osx-10.11.6
  /nix/store/pidsy7a5fgcn2zmwh7kqxifxld4p0nzf-patch-2.7.5
  /nix/store/plrjckv5f8a7p2ahfa0fyp2ak7p2zrcb-ruby-2.3.5
  /nix/store/pnix3c1k2s04myksynaz7cvhmxfqykh0-readline-6.3p08
  /nix/store/q2s7gbhzvz18qkjsf4d1kgriadkx37y7-libyaml-0.1.7
  /nix/store/qblr84z7kr758c81wl0v905wp0ax6xg4-python3.6-bootstrapped-pip-9.0.1
  /nix/store/qfngbnd56wp7d7kr033zw1ldx19mykfg-ncurses-5.9-man
  /nix/store/qvxrb47rch3fbs7l2hb1z2jn5c02viir-bash-4.4-p12-dev
  /nix/store/r9pgz13rajk9dy760qlr1slgb2nkipgf-Security-osx-10.9.5
  /nix/store/rlv9zq0hk4kpp7gawzaxl5qq61shgy6f-openssl-1.0.2n-bin
  /nix/store/sa6n3896ml27m5riibqlnw3jf9bnna93-adv_cmds-osx-10.5.8-locale
  /nix/store/sbmi2z5mpd2f2cpmxwcwq2dwmw99x9pj-hook
  /nix/store/sp156yqv4q8z9vysxq19yxapnqzji50x-python3.6-setuptools-38.2.3
  /nix/store/srviadnrqzwgdpqbsllrx4ladgd9hq2g-libmpc-1.0.3
  /nix/store/vj0jiys5nq5lywgxd63zw21makgd8p86-gnugrep-3.1
  /nix/store/vmqhnlgbx65yhvnk75mpvban6kdbg1is-python3.6-scipy-1.0.0
  /nix/store/w009avz9c5cxykv1jflsnby6psp44maw-binutils-2.28.1
  /nix/store/wc29hh57f1fq1kngfsad7g4244l0cgp6-gtest-1.8.0
  /nix/store/wcb8q1pjrsy47hd3mniis54c43bafkqw-bash-4.4-p12-man
  /nix/store/wg34l54cdqf2qqj86477mxbg5gl4dz6g-coreutils-8.28
  /nix/store/wslgsgv6la186lj48kh4w0hl5yfm6fpl-hook
  /nix/store/xjs1xr8bnf63l752mjj4x4jxr0rz79mc-gdbm-1.13
  /nix/store/xn2wicif15cvls0qfslz6cnwg6yi1zy5-expand-response-params
  /nix/store/yv2g9zglvxgl5xqv34kgv8x5xfpaqn2b-rhash-1.3.3
  /nix/store/z043bjz84yb93iz8vyh8in5qf859mcv5-bash-4.4-p12-doc
  /nix/store/z1qgyaqzj8w0c07hnh72mbiqhc0ckbqq-libxml2-2.9.7
  /nix/store/z2769qy0vzf1c12vrvx6qp01dr27ydll-pcre-8.41
  /nix/store/zgqc993647dnyngsa95cgxb0fx2rjfd9-gcc-wrapper-6.4.0
  /nix/store/zva3ls93g4wcl1a1l0b7mp39m7455qag-gfortran-6.4.0
fetching path ‘/nix/store/z043bjz84yb93iz8vyh8in5qf859mcv5-bash-4.4-p12-doc’...
fetching path ‘/nix/store/hgaxirm3zf7yl70wazby2lcdik8q2qn3-bash-4.4-p12-info’...
fetching path ‘/nix/store/wcb8q1pjrsy47hd3mniis54c43bafkqw-bash-4.4-p12-man’...
fetching path ‘/nix/store/naqkzg617irnxzxq84jskczbc6544l5j-Libsystem-osx-10.11.6’...
fetching path ‘/nix/store/sa6n3896ml27m5riibqlnw3jf9bnna93-adv_cmds-osx-10.5.8-locale’...
fetching path ‘/nix/store/c9a94gv8mlinlq86idsp3q7nvzsqf6z0-Theano-0.9.0.tar.gz’...
fetching path ‘/nix/store/r9pgz13rajk9dy760qlr1slgb2nkipgf-Security-osx-10.9.5’...
fetching path ‘/nix/store/sbmi2z5mpd2f2cpmxwcwq2dwmw99x9pj-hook’...

*** Downloading ‘https://cache.nixos.org/nar/07n6wnnsa7c2vv42qbvgjc7brnwnsypgyc9lssvzl714cwn6nr1w.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/z043bjz84yb93iz8vyh8in5qf859mcv5-bash-4.4-p12-doc’...

*** Downloading ‘https://cache.nixos.org/nar/04dzl4jlhxhisiby9lyw2k6q2w5ns3xy1h6gfdc14qn649lshy2f.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/hgaxirm3zf7yl70wazby2lcdik8q2qn3-bash-4.4-p12-info’...

*** Downloading ‘https://cache.nixos.org/nar/08di0250slfpvsfhm47fy4k6c5a745l0i4ywwjxkikbbq6j8yv9z.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/wcb8q1pjrsy47hd3mniis54c43bafkqw-bash-4.4-p12-man’...

*** Downloading ‘https://cache.nixos.org/nar/0a24jvxrq6sw6xvisqazp95f9g214jkxm66l55wwl6r7sxw25iqg.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/naqkzg617irnxzxq84jskczbc6544l5j-Libsystem-osx-10.11.6’...

*** Downloading ‘https://cache.nixos.org/nar/1vmskvnk81xmy2qbmcz73krmwbxkgk7lf6vwk2png0x2sqid498g.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/sa6n3896ml27m5riibqlnw3jf9bnna93-adv_cmds-osx-10.5.8-locale’...

*** Downloading ‘https://cache.nixos.org/nar/13vylx18w2vd2fh4dxh4b4yzam67zi95q4a6qhbym9x0azbn495a.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/c9a94gv8mlinlq86idsp3q7nvzsqf6z0-Theano-0.9.0.tar.gz’...

*** Downloading ‘https://cache.nixos.org/nar/1nvlmjhg16bg3fdcs631g6jsnp2gvav2g3fi4v53j5r6frywjbf5.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/r9pgz13rajk9dy760qlr1slgb2nkipgf-Security-osx-10.9.5’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/0b0dp6i8cw0ar9mx1fp9kj39q1hjlc1s2srrm63bcwxvi21xm39s.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/sbmi2z5mpd2f2cpmxwcwq2dwmw99x9pj-hook’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   456  100   456    0     0    456      0  0:00:01 --:--:--  0:00:01  3648

fetching path ‘/nix/store/538v3dc5js1g2bs8zhg9kjvyxrsipzg7-apple-framework-OpenGL’...

*** Downloading ‘https://cache.nixos.org/nar/0rq04xjq9965kf8h7mj60j7cyv83svazxiyrsyvjygd2wiznzv1n.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/538v3dc5js1g2bs8zhg9kjvyxrsipzg7-apple-framework-OpenGL’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 36968  100 36968    0     0  36968      0  0:00:01 --:--:--  0:00:01 93353

fetching path ‘/nix/store/wc29hh57f1fq1kngfsad7g4244l0cgp6-gtest-1.8.0’...
100  107k  100  107k    0     0   107k      0  0:00:01 --:--:--  0:00:01  163k

100 88800  100 88800    0     0  88800      0  0:00:01 --:--:--  0:00:01  146k

fetching path ‘/nix/store/fxpln82wwfalhcd7saaibspnzl6hagkm-hook’...
fetching path ‘/nix/store/a54w9gf81x90lcq7907bm9wnqsys60a4-libunwind-osx-10.11.6’...

*** Downloading ‘https://cache.nixos.org/nar/1fal562kjsh0ryfdmyypg3wm5ks2d3y534pgzbk9636rkg99j6yd.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/wc29hh57f1fq1kngfsad7g4244l0cgp6-gtest-1.8.0’...
100  164k  100  164k    0     0   164k      0  0:00:01 --:--:--  0:00:01  199k

*** Downloading ‘https://cache.nixos.org/nar/0mfzfh3cf299wzzm0zsc21hap0zlflx7qlfxwd4f2ibfwhzkk5kz.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/a54w9gf81x90lcq7907bm9wnqsys60a4-libunwind-osx-10.11.6’...

*** Downloading ‘https://cache.nixos.org/nar/19419hc90zbmxcy0m3vsj7f9r3n23fdh4ynwk8hiamvgjl1zpdzw.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/fxpln82wwfalhcd7saaibspnzl6hagkm-hook’...

  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0fetching path ‘/nix/store/qfngbnd56wp7d7kr033zw1ldx19mykfg-ncurses-5.9-man’...
100 78852  100 78852    0     0  78852      0  0:00:01 --:--:--  0:00:01  124k
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
fetching path ‘/nix/store/p9ly1j40b5z33iir8jhpvgh2mxcrwlsm-objc4-osx-10.11.6’...
100  271k  100  271k    0     0   271k      0  0:00:01 --:--:--  0:00:01  306k

fetching path ‘/nix/store/0g59f3cx8pgz43bdhccr4brlv436zdjq-ocl-icd-2.2.10.tar.gz’...
 10 3043k   10  322k    0     0   322k      0  0:00:09 --:--:--  0:00:09  327k
*** Downloading ‘https://cache.nixos.org/nar/0q4w43g978m6cn2fjv0dilgwwcpf3529s9prh2mb2gzy4vf41irs.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/qfngbnd56wp7d7kr033zw1ldx19mykfg-ncurses-5.9-man’...
 29  920k   29  271k    0     0   271k      0  0:00:03  0:00:01  0:00:02  268k  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/1rhgnwfa6j7qin5h20368wkc5fd0bwmxmpi6xb90ljxl0asmpqyv.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/p9ly1j40b5z33iir8jhpvgh2mxcrwlsm-objc4-osx-10.11.6’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/176g7qk363hpvcwxyv0l71cssb6aw7q1aqspqwdanbw8p3x4mz93.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/0g59f3cx8pgz43bdhccr4brlv436zdjq-ocl-icd-2.2.10.tar.gz’...
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1740  100  1740    0     0   1740      0  0:00:01 --:--:--  0:00:01  7981

fetching path ‘/nix/store/l5sszbdq6czlbgb5dh3s0abv6vmwvp8s-opencl-headers-2.1-2016-11-29’...
100  7884  100  7884    0     0   7884      0  0:00:01 --:--:--  0:00:01 31536

fetching path ‘/nix/store/7dcqr14842hnsby1k1769p15vzlbyja1-source’...

*** Downloading ‘https://cache.nixos.org/nar/0wciwymxjxw12ffhy8nq7y62c7an2r0z2s1x73jj8239ad78ihnn.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/l5sszbdq6czlbgb5dh3s0abv6vmwvp8s-opencl-headers-2.1-2016-11-29’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/0l499fdnh62wsc83zxykgl7lc3gbv2fv33kv7l4d6szgkfvq6zan.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/7dcqr14842hnsby1k1769p15vzlbyja1-source’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  920k  100  920k    0     0   920k      0  0:00:01  0:00:01 --:--:--  596k

fetching path ‘/nix/store/a2sbppkyciv0w39f76q20sajwflclk1i-source’...
100 24208  100 24208    0     0  24208      0  0:00:01 --:--:--  0:00:01 40822

fetching path ‘/nix/store/hiv85an0qyzj6ps88f5pvkbbdj8238nj-bash-4.4-p12’...

*** Downloading ‘https://cache.nixos.org/nar/1z70324z81mnwbikx3pmwm9b6q7gii3hmradsdpqfvghyi8k09hr.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/a2sbppkyciv0w39f76q20sajwflclk1i-source’...

*** Downloading ‘https://cache.nixos.org/nar/1007740nh2cfj5bxf8idg21rjv7wzcwzvbb7c5zk1bjhhipqf2fx.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/hiv85an0qyzj6ps88f5pvkbbdj8238nj-bash-4.4-p12’...
100 23440  100 23440    0     0  23440      0  0:00:01 --:--:--  0:00:01 40553

  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0fetching path ‘/nix/store/16zwff4lgnfn8pfhh4z2hsfb5jmypg1m-bzip2-1.0.6.0.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/100xxyjszwzjyp7gflf7s9w3v1m7pv017gph8a78q8m0yawc239f.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/16zwff4lgnfn8pfhh4z2hsfb5jmypg1m-bzip2-1.0.6.0.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  371k  100  371k    0     0   371k      0  0:00:01  0:00:01 --:--:--  264k

fetching path ‘/nix/store/ljqlxklq0byh11cvkajms8fcrg6ggl8j-expand-response-params’...
100  332k  100  332k    0     0   332k      0  0:00:01  0:00:01 --:--:--  256k
100 3043k  100 3043k    0     0  1521k      0  0:00:02  0:00:02 --:--:-- 1306k

100  443k  100  443k    0     0   443k      0  0:00:01  0:00:01 --:--:--  349k
fetching path ‘/nix/store/m94dx1avfswz5i1fglnpy6b4vv9180sn-gawk-4.2.0’...


100  198k  100  198k    0     0   198k      0  0:00:01  0:00:01 --:--:--  183k


*** Downloading ‘https://cache.nixos.org/nar/1y6lq1w4j7mzc8yr2y18rizv94njkzrrlx2xzffzs0hy15vb7rcw.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/ljqlxklq0byh11cvkajms8fcrg6ggl8j-expand-response-params’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0fetching path ‘/nix/store/akvz95nj47qmx4mk288w685dz1bg7dgp-gnumake-4.2.1’...
fetching path ‘/nix/store/80w6gjxb98dfrvxj4d7climx6wnz2hx0-gnused-4.4’...
fetching path ‘/nix/store/cqa92a7lq6affdfwskgl0k9i5m1kvxkn-libc++abi-4.0.1’...

*** Downloading ‘https://cache.nixos.org/nar/0q77mnv48j550cnhxs095jwiqcmql0vd4c2kv63vvgk1ydbpjpqb.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/m94dx1avfswz5i1fglnpy6b4vv9180sn-gawk-4.2.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/03d42v1z0jd3lc85nyc7il6xkp4xj6y3nixy3y603qsx33axjysf.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/akvz95nj47qmx4mk288w685dz1bg7dgp-gnumake-4.2.1’...

*** Downloading ‘https://cache.nixos.org/nar/1qjqbgpvzafq753qs8fk3y2ydhsaf8qq2v2rc7aai3a7dwbpjbry.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/cqa92a7lq6affdfwskgl0k9i5m1kvxkn-libc++abi-4.0.1’...

*** Downloading ‘https://cache.nixos.org/nar/0qxqg265d0n0ab2ab2dfm9xsix447mxsgpbbbhdbz9z2iryfcfiq.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/80w6gjxb98dfrvxj4d7climx6wnz2hx0-gnused-4.4’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 29044  100 29044    0     0  29044      0  0:00:01 --:--:--  0:00:01 42837

fetching path ‘/nix/store/flcnc4b99h8znal2mh78889wah9kxpsm-libffi-3.2.1’...

*** Downloading ‘https://cache.nixos.org/nar/12k78whhac70avgp5f2jh55bfzc52683f7nnkm8fhs18ic2y346i.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/flcnc4b99h8znal2mh78889wah9kxpsm-libffi-3.2.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2088  100  2088    0     0   2088      0  0:00:01 --:--:--  0:00:01  4296

fetching path ‘/nix/store/f28h9qgxssx24d1n8apd0si73vqz7xh7-libiconv-osx-10.11.6’...
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/1055sj65ljbx780mdzp0h63izr7pmq0rb5ka7k9fjfs9sk36k89s.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/f28h9qgxssx24d1n8apd0si73vqz7xh7-libiconv-osx-10.11.6’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  334k  100  334k    0     0   334k      0  0:00:01  0:00:01 --:--:--  276k

fetching path ‘/nix/store/nk5b5ks6vdplcwn4grs7qd5pdf35viqn-ncurses-5.9’...
  0 94924    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/13jkrna60ys3z4byhzrp2ww11xa0x6y8gdfasc1azmmx92svq8md.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/nk5b5ks6vdplcwn4grs7qd5pdf35viqn-ncurses-5.9’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 13472  100 13472    0     0  13472      0  0:00:01 --:--:--  0:00:01 25228

fetching path ‘/nix/store/qvxrb47rch3fbs7l2hb1z2jn5c02viir-bash-4.4-p12-dev’...
100 94924  100 94924    0     0  94924      0  0:00:01 --:--:--  0:00:01  112k
100 95080  100 95080    0     0  95080      0  0:00:01 --:--:--  0:00:01  113k
100  104k  100  104k    0     0   104k      0  0:00:01 --:--:--  0:00:01  126k

*** Downloading ‘https://cache.nixos.org/nar/17l7ng3jpwxjq7jmhbxilgwcmzpfsvizh7q5rgpy4ak6hwahqf6m.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/qvxrb47rch3fbs7l2hb1z2jn5c02viir-bash-4.4-p12-dev’...



fetching path ‘/nix/store/9wyqmabhqlr399xvga704mrdwjlp1cqa-bzip2-1.0.6.0.1-bin’...
fetching path ‘/nix/store/30h86p0x12am40i2xlbhzirxy6x75yq3-ed-1.14.2’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0fetching path ‘/nix/store/55nlilzsardh0vqlfr24483my0lahb8r-gzip-1.8’...

*** Downloading ‘https://cache.nixos.org/nar/0y0p3hgm9rr354pi8vxf5nyhfciq5gawmly0x9xfy50wjxz1nvjs.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/9wyqmabhqlr399xvga704mrdwjlp1cqa-bzip2-1.0.6.0.1-bin’...

*** Downloading ‘https://cache.nixos.org/nar/1gviz9fcm7ni9k2fm0bzm13q7rg4l7fzni10la8i384bfw4dlap3.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/30h86p0x12am40i2xlbhzirxy6x75yq3-ed-1.14.2’...

*** Downloading ‘https://cache.nixos.org/nar/15avpdicplcjx0csdgl12w9cs8h57i08rs16v3l39w2538b6bvwc.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/55nlilzsardh0vqlfr24483my0lahb8r-gzip-1.8’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  288k  100  288k    0     0   288k      0  0:00:01  0:00:01 --:--:--  234k

fetching path ‘/nix/store/h7hipm2yxyzxaigms966rbm89m0qfny4-libc++-4.0.1’...

*** Downloading ‘https://cache.nixos.org/nar/0479y202xgn86dh74wm224xpy2yjdd3ryzjhmksa0pyn2dhand6r.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/h7hipm2yxyzxaigms966rbm89m0qfny4-libc++-4.0.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 50140  100 50140    0     0  50140      0  0:00:01 --:--:--  0:00:01  106k

fetching path ‘/nix/store/fkv71zb5cqz8c427j3cwwkwbin9w182g-libffi-3.2.1-dev’...
100 54284  100 54284    0     0  54284      0  0:00:01 --:--:--  0:00:01 83901

100  707k  100  707k    0     0   353k      0  0:00:02  0:00:02 --:--:--  315k
fetching path ‘/nix/store/z2769qy0vzf1c12vrvx6qp01dr27ydll-pcre-8.41’...
100 18268  100 18268    0     0  18268      0  0:00:01 --:--:--  0:00:01 32332


fetching path ‘/nix/store/ma5ycdii4s8inq939y0c4izldgwlgfr4-xz-5.2.3’...

*** Downloading ‘https://cache.nixos.org/nar/0gi7zfs9cy70a6vsqmxkhqkx2yhc9yv3291sl6kk5dhz03sbyph8.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/fkv71zb5cqz8c427j3cwwkwbin9w182g-libffi-3.2.1-dev’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/1v99xbhzasqsax8m3imr0ij9886anffhq76d3d5wjjv7mv7r1jzz.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/z2769qy0vzf1c12vrvx6qp01dr27ydll-pcre-8.41’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0fetching path ‘/nix/store/h9y6z1hprv0rw0h4k34i1fs80lhp5v6p-zlib-1.2.11’...
100 42504  100 42504    0     0  42504      0  0:00:01 --:--:--  0:00:01 61421

fetching path ‘/nix/store/pidsy7a5fgcn2zmwh7kqxifxld4p0nzf-patch-2.7.5’...

*** Downloading ‘https://cache.nixos.org/nar/00kjiqgn92yqj3y6ka7cdqx7mw0plmj7jx1x52rnnxcfafz2yb0s.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/ma5ycdii4s8inq939y0c4izldgwlgfr4-xz-5.2.3’...

*** Downloading ‘https://cache.nixos.org/nar/19gq2mmn3hb3lqswca4ak6wdz94l5pfjgk2kzj3g985gpbhga6cr.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/h9y6z1hprv0rw0h4k34i1fs80lhp5v6p-zlib-1.2.11’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/0kc46dgp2vbcm97azbpga49szz3ywha45mlndlv3v7a6v4rc1ip8.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/pidsy7a5fgcn2zmwh7kqxifxld4p0nzf-patch-2.7.5’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  5088  100  5088    0     0   5088      0  0:00:01 --:--:--  0:00:01 20516

100  508k  100  508k    0     0   508k      0  0:00:01  0:00:01 --:--:--  359k

100  351k  100  351k    0     0   351k      0  0:00:01  0:00:01 --:--:--  259k

fetching path ‘/nix/store/4cvfxz3h7q6jbj7cm3mxcr9qm998hp55-ncurses-5.9-dev’...
100 69896  100 69896    0     0  69896      0  0:00:01 --:--:--  0:00:01  121k

fetching path ‘/nix/store/02y76k8f1pj6dq2brwbf26cpzx0hfnzm-xz-5.2.3-bin’...
100 91268  100 91268    0     0  91268      0  0:00:01 --:--:--  0:00:01  139k

100 46292  100 46292    0     0  46292      0  0:00:01 --:--:--  0:00:01 62053

*** Downloading ‘https://cache.nixos.org/nar/10hg676w90kvp1nxg4pjbzqqnfyk7npifyj89zhab4q543swgi14.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/4cvfxz3h7q6jbj7cm3mxcr9qm998hp55-ncurses-5.9-dev’...

*** Downloading ‘https://cache.nixos.org/nar/0hjfhds6wjz9v8s63mmyv1plicgx7xhjhk3k7xp3h0sfg5ikmks1.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/02y76k8f1pj6dq2brwbf26cpzx0hfnzm-xz-5.2.3-bin’...

fetching path ‘/nix/store/w009avz9c5cxykv1jflsnby6psp44maw-binutils-2.28.1’...
fetching path ‘/nix/store/bj0qx4cz60b2pdfpwhixzqjdqsgcpsvf-zlib-1.2.11-dev’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  156k  100  156k    0     0   156k      0  0:00:01 --:--:--  0:00:01  167k

fetching path ‘/nix/store/vj0jiys5nq5lywgxd63zw21makgd8p86-gnugrep-3.1’...

*** Downloading ‘https://cache.nixos.org/nar/1qam5p21xbfvd8853g487chg02ss4hrc22fbwsq0b47n8nzrrm5f.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/bj0qx4cz60b2pdfpwhixzqjdqsgcpsvf-zlib-1.2.11-dev’...

*** Downloading ‘https://cache.nixos.org/nar/0w2jhwrq405mimwvbf59l2ckdwnhvpk13g95yl0aa7kq9bpd4l43.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/w009avz9c5cxykv1jflsnby6psp44maw-binutils-2.28.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/18p03clb8grsd416c9vnifsp2v93rbby7m0mx30yw03q9fw0xyar.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/vj0jiys5nq5lywgxd63zw21makgd8p86-gnugrep-3.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 35472  100 35472    0     0  35472      0  0:00:01 --:--:--  0:00:01 81921

100  655k  100  655k    0     0   655k      0  0:00:01  0:00:01 --:--:--  378k

fetching path ‘/nix/store/nap0lg6bl691gh9wars1scw8qvbq875d-ICU-osx-10.10.5’...
fetching path ‘/nix/store/fwklig0wxkqa4h43j7j8qk904mff677r-cctools-port-895’...
fetching path ‘/nix/store/lx0sj40vrgmabwsd2w4blbwyiwicd82p-gettext-0.19.8’...
fetching path ‘/nix/store/7r5mrc8m2kfm2dl1ryv1l5pjqlsqprm7-gmp-6.1.2’...
100 76832  100 76832    0     0  76832      0  0:00:01 --:--:--  0:00:01  125k

fetching path ‘/nix/store/8121g71248csyy5c5d9n3ga0fa02xs91-llvm-4.0.1-lib’...

*** Downloading ‘https://cache.nixos.org/nar/00qglwnr3xmjv8i4yggbnpq6kl57y0xh443xfhvpgjbyrrm8kcnb.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/fwklig0wxkqa4h43j7j8qk904mff677r-cctools-port-895’...

*** Downloading ‘https://cache.nixos.org/nar/0qlnbz4g0irkmidjyz837mpj2fksspy2xglblknqfzhlhz60h9hl.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/7r5mrc8m2kfm2dl1ryv1l5pjqlsqprm7-gmp-6.1.2’...

*** Downloading ‘https://cache.nixos.org/nar/0lzsnnxdy6r0inw973id71bagpavr53i9j4d638rw17d68lyf4b6.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/nap0lg6bl691gh9wars1scw8qvbq875d-ICU-osx-10.10.5’...

*** Downloading ‘https://cache.nixos.org/nar/1vfzfy6ifpsbrcnvzvpzzk38l7zqv244jv9jpvrqm3bqagbiinv1.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/lx0sj40vrgmabwsd2w4blbwyiwicd82p-gettext-0.19.8’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/1621472axg3k7kx3yy0wimnrwbh7psklfkyywzdw5356lfyvpk7n.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/8121g71248csyy5c5d9n3ga0fa02xs91-llvm-4.0.1-lib’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 27092  100 27092    0     0  27092      0  0:00:01 --:--:--  0:00:01 37837     0 --:--:-- --:--:-- 0:00:01 94065--:--:--     0

100  119k  100  119k    0     0   119k      0  0:00:01 --:--:--  0:00:01  148k

100  256k  100  256k    0     0   256k      0  0:00:01  0:00:01 --:--:--  235k

fetching path ‘/nix/store/wg34l54cdqf2qqj86477mxbg5gl4dz6g-coreutils-8.28’...
  1 9932k    1  169k    0     0   16  0:00:24  0:00:01  0:00:23  234k9k      0  0:00:58  0:00:01  0:00:57  148k
*** Downloading ‘https://cache.nixos.org/nar/0jdb6pgf7m3n3gvjaf24pcr5mq7iphcl65bdjgb6ql5i0zfq8y5g.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/wg34l54cdqf2qqj86477mxbg5gl4dz6g-coreutils-8.28’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 1246k  100 1246k    0     0   623k      0  0:00:02  0:00:02 --:--:--  510k  515k

100  613k  100  613k    0     0   306k      0  0:00:02  0:00:02 --:--:--  289k0:00:0  0:00:12  011  469k:00:03  0:00:09  613k

fetching path ‘/nix/store/05jkjd693hyp4idai91cwmzwycczfd4i-diffutils-3.6’...
fetching path ‘/nix/store/m5fp5qahgjk1dj0aqls0pjw8vfnjah0v-findutils-4.6.0’...

*** Downloading ‘https://cache.nixos.org/nar/1k7cvl5wjm6s3wx8hx9rk7zh2jav3api5k9x7fb1a8x603cr9jm5.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/m5fp5qahgjk1dj0aqls0pjw8vfnjah0v-findutils-4.6.0’...

*** Downloading ‘https://cache.nixos.org/nar/0bjicmv0mdl5njsrclxs660iwvs3brywidjf0siqwadsfhmcmp0i.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/05jkjd693hyp4idai91cwmzwycczfd4i-diffutils-3.6’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 1992k  100 1992k    0     0   664k      0  0:00:03  0:00:03 --:--:--  527k

fetching path ‘/nix/store/gifgxzrcck9s918xagm9vqmhcas40d7k-gnutar-1.29’...

*** Downloading ‘https://cache.nixos.org/nar/08xv09faxzd3w4xd03qxw6z4mx30sn99asnqim35hcxpfkgjjs3z.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/gifgxzrcck9s918xagm9vqmhcas40d7k-gnutar-1.29’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  133k  100  133k    0     0   133k      0  0:00:01  0:00:01 --:--:--  107k10  0:00:04  0:00:06 4  0:00:05  840k 642k

100  206k  100  206k    0     0   206k      0  0:00:01  0:00:01 --:--:--  138k

fetching path ‘/nix/store/wslgsgv6la186lj48kh4w0hl5yfm6fpl-hook’...
 57 9932k   57 5686k    0     0  1137k      0  0:00:08  0:00:05  0:00:03 1139k
*** Downloading ‘https://cache.nixos.org/nar/1dninp7g38wjxi5lv3rjyvim6bws5qcp05caml48y8sm2mjan5wa.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/wslgsgv6la186lj48kh4w0hl5yfm6fpl-hook’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   360  100   360    0     0    360      0  0:00:01 --:--:--  0:00:01   426

100  524k  100  524k    0     0   262k      0  0:00:02  0:00:02 --:--:--  233k00:06  0: 0:00:06 --:--:-- 1206k00:06 --:--:-- 1704k

100 9634k  100 9634k    0     0  1605k      0  0:00:06  0:00:06 --:--:-- 1934k

fetching path ‘/nix/store/ci1svxd1wn12hlfw8lkab75zjvnryg78-cctools-binutils-darwin’...
100 6919k  100 6919k    0     0  1153k      0  0:00:06  0:00:06 --:--:-- 1390k

100 9932k  100 9932k    0     0  1655k      0  0:00:06  0:00:06 --:--:-- 2017k

fetching path ‘/nix/store/4f5vbn3d0gmmyw1h2lafiysnjac18v5x-CF-osx-10.10.5’...
fetching path ‘/nix/store/imk7znwmgcg2rs4rljiz6cvlfw9jc6bk-llvm-4.0.1’...

*** Downloading ‘https://cache.nixos.org/nar/0pdlmb8sgd3zmb51r1gm6j0km1mr3r1gvf2gf7k8ksfiaqc69ndb.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/ci1svxd1wn12hlfw8lkab75zjvnryg78-cctools-binutils-darwin’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/1j1k49fiah5646vq1i4rj24b96112c04qxnzmgzs5wbw8nc0p75l.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/imk7znwmgcg2rs4rljiz6cvlfw9jc6bk-llvm-4.0.1’...

*** Downloading ‘https://cache.nixos.org/nar/17ci3nnlklmmb1y9709b7lw7bmac9d9vkykblpc22qs7nzq1lqkb.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/4f5vbn3d0gmmyw1h2lafiysnjac18v5x-CF-osx-10.10.5’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   484  100   484    0     0    484      0  0:00:01 --:--:--  0:00:01  1029

fetching path ‘/nix/store/bwin4ynjf9jbmv8fa5kh6nxa1jxc4ywl-cctools-binutils-darwin-wrapper’...

*** Downloading ‘https://cache.nixos.org/nar/0d4d49qcsyd7dzfziv7yw2sar6scnf5xdq2hvp1l01574dm240b8.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/bwin4ynjf9jbmv8fa5kh6nxa1jxc4ywl-cctools-binutils-darwin-wrapper’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  554k  100  554k    0     0   554k      0  0:00:01  0:00:01 --:--:--  374k

fetching path ‘/nix/store/gylibq0hibyl3raqy3f90ny4lkwhmgav-adv_cmds-osx-10.5.8-ps’...
fetching path ‘/nix/store/gms9y6zlzna5f2zhv3r15ibfm96wi80r-cctools-port-895’...
fetching path ‘/nix/store/2hwgmqbvp9yr3g9bvxwqaar5bc5xvw9n-configd-osx-10.8.5’...
fetching path ‘/nix/store/xn2wicif15cvls0qfslz6cnwg6yi1zy5-expand-response-params’...
fetching path ‘/nix/store/7dc19cgm1nn64q86w1yfj7cdf1p4p7zm-expat-2.2.5’...
fetching path ‘/nix/store/5iri1yyvn020jzljhfri95i6rmwzaz8x-gcc-6.4.0-lib’...

*** Downloading ‘https://cache.nixos.org/nar/08xn52kc2dqfgkrfzgi6wx27ys3r59amba4y76kh3gd4hd88sqmx.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/2hwgmqbvp9yr3g9bvxwqaar5bc5xvw9n-configd-osx-10.8.5’...

*** Downloading ‘https://cache.nixos.org/nar/1p2hsf7imi3lrk4l3rsf55ni811ha2cij6qp7b3369di150915dl.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/gylibq0hibyl3raqy3f90ny4lkwhmgav-adv_cmds-osx-10.5.8-ps’...

*** Downloading ‘https://cache.nixos.org/nar/15jmmj5yfcx5p9iv894mfgflbynab2lj9i8b25gj3ycs4nkghs6b.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/gms9y6zlzna5f2zhv3r15ibfm96wi80r-cctools-port-895’...

*** Downloading ‘https://cache.nixos.org/nar/0hfyd90qx9n0vhgaz27ibkj8kxpadcvmjyziqfd06xl67g55l1mf.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/xn2wicif15cvls0qfslz6cnwg6yi1zy5-expand-response-params’...

*** Downloading ‘https://cache.nixos.org/nar/1q3s26azgwwzws8dnmlvigifr9236vfkyh952smk8vmv5b2209nm.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/7dc19cgm1nn64q86w1yfj7cdf1p4p7zm-expat-2.2.5’...

*** Downloading ‘https://cache.nixos.org/nar/1psxv7lz2mj2rksj8s5qnc5y1q5ixbhpdy2ng5zs04iil4kvxmh2.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/5iri1yyvn020jzljhfri95i6rmwzaz8x-gcc-6.4.0-lib’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Ti  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0me  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--   % Total    % Received % Xferd  Average Speed--:--:-- --:--:--     Time    Time        0Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  4860  100  4860    0     0   4860      0  0:00:01  0:00:01 --:--:--  3486

fetching path ‘/nix/store/xjs1xr8bnf63l752mjj4x4jxr0rz79mc-gdbm-1.13’...

*** Downloading ‘https://cache.nixos.org/nar/1akfaswnzrhsw3wnnswl62m8z6dljgr4p50d17ry06lbv6knl59l.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/xjs1xr8bnf63l752mjj4x4jxr0rz79mc-gdbm-1.13’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0-:--:-- --:--:-- --: 0     0           0      0 --:--     0 0      0 --:--:-- ---:--:-- --:--:-- ---:--:-- --:--:--:--     0:-- 100  2148  100  2148    0     0   2148      0  0:00:01 --:--:--  0:00:01  4178

fetching path ‘/nix/store/8nfdr2cm40w09him958g1isrwdafc24m-gfortran-6.4.0-lib’...
100 64408  100 64408    0     0  64408      0  0:00:01 --:--:--  0:00:01  112k

fetching path ‘/nix/store/p1c1xx2711sxbsb1xb2vngrgbffdsbwn-libXau-1.0.8’...

*** Downloading ‘https://cache.nixos.org/nar/12vhbjyfr2aygmy3j0d4sz4rr5kwz8rmhlkcny300zwj2mif443j.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/8nfdr2cm40w09him958g1isrwdafc24m-gfortran-6.4.0-lib’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/13337gihxig8rw758g83v7z1j873was24pf6h856mp9m7q27x1k3.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/p1c1xx2711sxbsb1xb2vngrgbffdsbwn-libXau-1.0.8’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 15252  100 15252    0     0  15252      0  0:00:01 --:--:--  0:00:01 15821

fetching path ‘/nix/store/m1jqczxx1hfqiyhsa2xjjkksd6s7r9a6-libXdmcp-1.1.2’...

*** Downloading ‘https://cache.nixos.org/nar/0k2a8rq2rzdpnqbhag96hr7gdrnj0aj70bjcn1r9dp31dq4npbgd.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/m1jqczxx1hfqiyhsa2xjjkksd6s7r9a6-libXdmcp-1.1.2’...
100  113k  100  113k    0     0   113k      0  0:00:01 --:--:--  0:00:01  121k

  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0fetching path ‘/nix/store/9vpq5wm8fd8177cpfx6vlvqfrk7kb7aw-libiconv-osx-10.11.6’...
  4 1001k    4 50828    0     0  50828      0  0:00:20 --:--:--  0:00:20 92921
*** Downloading ‘https://cache.nixos.org/nar/0gaz9gpfgn3n7v4hfgsv6z9l7blia0sfc0k5wcqg99lykrlalbw4.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/9vpq5wm8fd8177cpfx6vlvqfrk7kb7aw-libiconv-osx-10.11.6’...
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  210k  100  210k    0     0   210k      0  0:00:01  0:00:01 --:--:--  160k

fetching path ‘/nix/store/z1qgyaqzj8w0c07hnh72mbiqhc0ckbqq-libxml2-2.9.7’...
100  6248  100  6248    0     0   6248      0  0:00:01 --:--:--  0:00:01  9524

fetching path ‘/nix/store/q2s7gbhzvz18qkjsf4d1kgriadkx37y7-libyaml-0.1.7’...

*** Downloading ‘https://cache.nixos.org/nar/0j3ki2fjk82varvi3arg01ha4vv03imzypwdzr5ip85zvz37vik3.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/z1qgyaqzj8w0c07hnh72mbiqhc0ckbqq-libxml2-2.9.7’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/0aksmgba3dqip6mffv3pzdvj8y0y67ab5c5gla85xll3q82bzxbd.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/q2s7gbhzvz18qkjsf4d1kgriadkx37y7-libyaml-0.1.7’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  7384  100  7384    0     0   7384      0  0:00:01 --:--:--  0:00:01 11795

fetching path ‘/nix/store/hgmk9bqk95r832rlb14jrvy4z8kd4ic7-mpfr-3.1.3’...
100  759k  100  759k    0     0   759k      0  0:00:01  0:00:01 --:--:--  419k

fetching path ‘/nix/store/lvzr18f193cyhz5qkx3jlbzxbygm50sb-libxcb-1.12’...

*** Downloading ‘https://cache.nixos.org/nar/1k1nakhza0ffy6waj0mjk1lik36hdg72j71dqcmbjd80s0cymyxf.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/hgmk9bqk95r832rlb14jrvy4z8kd4ic7-mpfr-3.1.3’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 1246k  100 1246k    0     0  1246k      0  0:00:01  0:00:01 --:--:--  630k

*** Downloading ‘https://cache.nixos.org/nar/1yg4q4il52xr8f5nadr1cpxv9mmd093yzg0qgwgnxsk6xxz089nz.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/lvzr18f193cyhz5qkx3jlbzxbygm50sb-libxcb-1.12’...

fetching path ‘/nix/store/8yj34q10hbn5n290kbs1lv3337pgad78-openssl-1.0.2n’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/0l6mafjrpwnj0cfbnxf9wqdg5ws3i8s5zpwz7gzkjnr1kspv4188.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/8yj34q10hbn5n290kbs1lv3337pgad78-openssl-1.0.2n’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 48232  100 48232    0     0  48232      0  0:00:01 --:--:--  0:00:01 53413

fetching path ‘/nix/store/5g1cvixic30ihkb9inc9kavml0ka06xx-cctools-binutils-darwin’...
100 1001k  100 1001k    0     0  1001k      0  0:00:01  0:00:01 --:--:--  527k
  0  148k    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
fetching path ‘/nix/store/gq581dfhxgk6qj99d55d2462sj4wxzxs-perl-5.24.3’...

*** Downloading ‘https://cache.nixos.org/nar/0pf2iydrvrzfksmwcz8n2sw4kfiw3g6c2czhp1cy3myfxwds3xyf.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/5g1cvixic30ihkb9inc9kavml0ka06xx-cctools-binutils-darwin’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/1ja8jdp57xc61w47r2kxivsi94lkyp9pq6a6vch9mvg8snijddi9.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/gq581dfhxgk6qj99d55d2462sj4wxzxs-perl-5.24.3’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  510k  100  510k    0     0   510k      0  0:00:01  0:00:01 --:--:--  328k

100  509k  100  509k    0     0   509k      0  0:00:01  0:00:01 --:--:--  380k
fetching path ‘/nix/store/laydnc0lxkd5yj6jr9s6zjsgyp8j6jr3-blas-3.7.1’...

fetching path ‘/nix/store/12cdx4p2n0m95qx0wy73mszgfg78z4vp-boost-1.65.1’...

*** Downloading ‘https://cache.nixos.org/nar/19867hc5bxycxv7cy3qq60h618vwq86lng7irqcgxlq2s3xqa9zm.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/laydnc0lxkd5yj6jr9s6zjsgyp8j6jr3-blas-3.7.1’...

*** Downloading ‘https://cache.nixos.org/nar/0hrkzbq76vd1d1gxpzyiay5r5x4p7cxdr86ijfhxzncp8j1xria0.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/12cdx4p2n0m95qx0wy73mszgfg78z4vp-boost-1.65.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  148k  100  148k    0     0   148k      0  0:00:01  0:00:01 --:--:--  136k

  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0fetching path ‘/nix/store/0a7mdz5pi9pvdsrk1g7nmqg206wvnkp5-gettext-0.19.8’...

*** Downloading ‘https://cache.nixos.org/nar/16pb5hijcdf0x1b97dd95skhw6dkdvs59mx9pd61p7iq8n5dxarz.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/0a7mdz5pi9pvdsrk1g7nmqg206wvnkp5-gettext-0.19.8’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  133k  100  133k    0     0   133k      0  0:00:01  0:00:01 --:--:--  103k

fetching path ‘/nix/store/8scmzasngp3kw0qd9iswyfgckl3c7512-libarchive-3.3.2-lib’...
100   484  100   484    0     0    484      0  0:00:01 --:--:--  0:00:01   647

fetching path ‘/nix/store/4lc86gg30f0y90jd6jqyyh0ah8sxhcmg-libX11-1.6.5’...

*** Downloading ‘https://cache.nixos.org/nar/08l2ii3i8h46izd702rlqar8l2nang8yyjca7bgp20m8lr4q8ygd.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/8scmzasngp3kw0qd9iswyfgckl3c7512-libarchive-3.3.2-lib’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/0hlhwczxj08b86n881jyj522cxnr2bcw6cipz9zyk968nmdlq0v9.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/4lc86gg30f0y90jd6jqyyh0ah8sxhcmg-libX11-1.6.5’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 15.8M  100 15.8M    0     0  3237k      0  0:00:05  0:00:05 --:--:-- 3753k

fetching path ‘/nix/store/8bzqpmr4jz20gp8q1m07a5szsyavikcj-cctools-binutils-darwin-wrapper’...
100 1006k  100 1006k    0     0  1006k      0  0:00:01  0:00:01 --:--:--  572k

  0 1640k    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0fetching path ‘/nix/store/92lbamiwas2ajwlz8a0jfl59lvardz79-clang-4.0.1’...
100  132k  100  132k    0     0   132k      0  0:00:01  0:00:01 --:--:--  111k


*** Downloading ‘https://cache.nixos.org/nar/0ldapqpj0kwfbc5kgbhf5ss0sgshj358nlq8vjjp7rymcsnm9wcd.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/8bzqpmr4jz20gp8q1m07a5szsyavikcj-cctools-binutils-darwin-wrapper’...
fetching path ‘/nix/store/srviadnrqzwgdpqbsllrx4ladgd9hq2g-libmpc-1.0.3’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/10cyjcnr8f70s377g6m79xgjkx8gjb643fzvlm1jpglhbvxj8p5c.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/92lbamiwas2ajwlz8a0jfl59lvardz79-clang-4.0.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  8  629k    8 51853    0     0  51853      0  0:00:12 --:--:--  0:00:12 687700:00:05 --0:00:25  0:00:01  0:00:24  181k:--:--  0:00:05 64147
*** Downloading ‘https://cache.nixos.org/nar/0s2q1m4c4981g9ym6vhgb8kiqnpwcwi479snvh9q16vcig4whlsb.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/srviadnrqzwgdpqbsllrx4ladgd9hq2g-libmpc-1.0.3’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  4856  100  4856    0     0   4856      0  0:00:01 --:--:--  0:00:01 15464

fetching path ‘/nix/store/7azzh6halm1x870jsr8jxswfi1slv3sl-libssh2-1.8.0’...

*** Downloading ‘https://cache.nixos.org/nar/1qz9x8lgrf3f5d714hcdgh3d8a9p3hc9ylzmmg7gpw7i8ns0yami.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/7azzh6halm1x870jsr8jxswfi1slv3sl-libssh2-1.8.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 55972  100 55972    0     0  55972      0  0:00:01 --:--:--  0:00:01 85584

fetching path ‘/nix/store/mbipsgr9szwqpcriswn4r4dndgbkad1w-openblas-0.2.20’...
100  281k  100  281k    0     0   281k      0  0:00:01  0:00:01 --:--:--  180k

fetching path ‘/nix/store/lsmpsz87p0d67xn1ah4xkw2gjrx3ahic-gcc-6.4.0’...
100  629k  100  629k    0     0   629k      0  0:00:01  0:00:01 --:--:--  414k

*** Downloading ‘https://cache.nixos.org/nar/002qh1kyajh2hbwi4zwrj7r8302ckadl622fkyx29caxsw83x2yz.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/mbipsgr9szwqpcriswn4r4dndgbkad1w-openblas-0.2.20’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
fetching path ‘/nix/store/zva3ls93g4wcl1a1l0b7mp39m7455qag-gfortran-6.4.0’...

*** Downloading ‘https://cache.nixos.org/nar/0vimkqd0la910mwll2s4mdrdrax2cxily9amj5l7czfb59zbjxgp.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/lsmpsz87p0d67xn1ah4xkw2gjrx3ahic-gcc-6.4.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0 0:00:13  368k
*** Downloading ‘https://cache.nixos.org/nar/07gl8khx27ghvarid0v0b1dvxwmzh2yazd8a227k42yxf43w9q4k.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/zva3ls93g4wcl1a1l0b7mp39m7455qag-gfortran-6.4.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 65212  100 65212    0     0  65212      0  0:00:01 --:--:--  0:00:01 66610

fetching path ‘/nix/store/cpchvd0ynp30ihkn85izf8xcr2mw9qah-libXext-1.3.3’...
100 1985k  100 1985k    0     0   992k      0  0:00:02  0:00:02 --:--:--  781k

fetching path ‘/nix/store/n1s6lwr3s0zkv6w8m8aiknk4y6d50l5p-curl-7.57.0’...

*** Downloading ‘https://cache.nixos.org/nar/0ivi1j7b1n4vfnj553fmyy8si8xm3j6k9hk3qn5k6nxzapk3jfpm.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/cpchvd0ynp30ihkn85izf8xcr2mw9qah-libXext-1.3.3’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/0hrffymsckgwlrf1dnkbmp5i6c3r80208n459wvbmwypd06a9zpy.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/n1s6lwr3s0zkv6w8m8aiknk4y6d50l5p-curl-7.57.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 1640k  100 1640k    0     0   546k      0  0:00:03  0:00:03 --:--:--  524k

fetching path ‘/nix/store/pnix3c1k2s04myksynaz7cvhmxfqykh0-readline-6.3p08’...
  1 86.1M    1  917k    0     0   458k      0  0:03:12  0:00:02  0:03:10  449k00:08  523k
*** Downloading ‘https://cache.nixos.org/nar/1kd7x03n1z9c0aifcz1qpxi8vmxnbqq134plja73bgmggq5dc3ir.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/pnix3c1k2s04myksynaz7cvhmxfqykh0-readline-6.3p08’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 22212  100 22212    0     0  22212      0  0:00:01 --:--:--  0:00:01 25183

fetching path ‘/nix/store/9wcmv7lsnkdcqsckcdblkl8nddy7kg3j-boost-1.65.1-dev’...
  0  190k    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/1m7493q1m4d57y0ph3i00i68kg5l6a37cws65z7z5lh54qk3012x.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/9wcmv7lsnkdcqsckcdblkl8nddy7kg3j-boost-1.65.1-dev’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  190k  100  190k    0     0   190k      0  0:00:01  0:00:01 --:--:--  148k

fetching path ‘/nix/store/nrz73afaldnfi0xabvrhfi2rha903ql9-mesa-8.0.5’...
  0   97k    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0438k0:00:10  0:00:04  0:00:06  593k
*** Downloading ‘https://cache.nixos.org/nar/0q31y3sl07plgnkx6bcz1cd42sc4bdic94bgazk91mlxsrmzyfar.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/nrz73afaldnfi0xabvrhfi2rha903ql9-mesa-8.0.5’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   97k  100   97k    0     0    97k      0  0:00:01  0:00:01 --:--:-- 63954

fetching path ‘/nix/store/yv2g9zglvxgl5xqv34kgv8x5xfpaqn2b-rhash-1.3.3’...

*** Downloading ‘https://cache.nixos.org/nar/0g2w3xnxr5pdfhjmp6qjzzfh3cdz7jqaik70mn8bffqk5131698s.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/yv2g9zglvxgl5xqv34kgv8x5xfpaqn2b-rhash-1.3.3’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  105k  100  105k    0     0   105k      0  0:00:01  0:00:01 --:--:-- 823180:10  0:00:06  0:00:04  788k:00:05  745k9  560k

fetching path ‘/nix/store/l5jqd222mh37ky4rivcjd9lpk322hfhv-sqlite-3.21.0’...

*** Downloading ‘https://cache.nixos.org/nar/0gdvwk6iq5rchghpcmgldczx7jyp0gvjj6dpip2lpgsghwsngbav.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/l5jqd222mh37ky4rivcjd9lpk322hfhv-sqlite-3.21.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  603k  100  603k    0     0   301k      0  0:00:02  0:00:02 --:--:--  260k 0:00:11  0:00:06  0:00:05  479k 853k0:00:07  0:01:03 1574k

fetching path ‘/nix/store/i0mzw72vsq9a5lmld9zssg4bcp820ylm-cmake-3.9.6’...

*** Downloading ‘https://cache.nixos.org/nar/0v832qjk6g6di3qkhg3rwhgjhgssaz4x3dh7gp6jr4fvrjb34947.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/i0mzw72vsq9a5lmld9zssg4bcp820ylm-cmake-3.9.6’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 7042k  100 7042k    0     0   782k      0  0:00:09  0:00:09 --:--:--  878k
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0 0  0:00:10  0:00:07  0:00:03  484k59 1629k
fetching path ‘/nix/store/2h4zfw7n907az0hmvhd9n52v218bln2f-python-2.7.14’...

*** Downloading ‘https://cache.nixos.org/nar/0i4wxwfxacl4wqdvsf0wz3dk9k6pf80r6b0377mgjkhn524lir3m.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/2h4zfw7n907az0hmvhd9n52v218bln2f-python-2.7.14’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 1255k  100 1255k    0     0   209k      0  0:00:06  0:00:06 --:--:--  264k25k      0  0:01:06  0:00:09  0:00:57 1593k

fetching path ‘/nix/store/rlv9zq0hk4kpp7gawzaxl5qq61shgy6f-openssl-1.0.2n-bin’...

*** Downloading ‘https://cache.nixos.org/nar/12brgfwwr3f91ridkinyxzm0c46rhy1193jzw3sc51zxh1hhdnlb.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/rlv9zq0hk4kpp7gawzaxl5qq61shgy6f-openssl-1.0.2n-bin’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 4938k  100 4938k    0     0   548k      0  0:00:09  0:00:09 --:--:--  608k 0:00:26  235k53 2335154 1689k28k

fetching path ‘/nix/store/cw65xsss0207hfyiqir6ddwbb1nnmy5s-python3-3.6.3’...
 11 3916k   11  441k    0     0   147k      0  0:00:26  0:00:03  0:00:23  133k  0   223k      0  0:00:30  0:00:08  0:00:22  264k
*** Downloading ‘https://cache.nixos.org/nar/0gk7djnhjqcchb7nbwny3w8j6s106ilyk7hb387a4wy8h323sf8n.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/cw65xsss0207hfyiqir6ddwbb1nnmy5s-python3-3.6.3’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  3 7893k    3  304k    0  17 15.4M    0      0     0   743k      0  0 0     0   740k      0  0:00:k      0  0:00:34  0:00:04      0   101k      0  0:01:17  0   3 7893k    3  304k    0     0  7797 15.4M    0     0  1217k      0     0   681k      0  0:0 0   678k      0  0:01:03928      0  0:00:42  0:00:87      0  0:01  3 7893k    3  304k    0     0  1M   17 15.4M    0     0 k    0     0   0     0   626k      0    78274      0  0:00:51  0:00:062389      0  0:02:09  0:00:05   18 41.9M   18 8144k    0     0   5  0     0  51991      054k      0   0     0   583k      81k      0  0:01:13  0:0  0:02:35  0:00:06  0:0:01:23  0:00:15  0:01  3 7893k    3  304k    0     0  44564    17 15.4M    0     0   989k      0  0     0   544k      0    0:01:19  0:00:15    0  0:03:01  0:00:07  0:01:29  0:00:16100  186k  100  186k    0     0  19082      0  0:00:10  0:00:10 --:--:-- 47350:00:170:18  0:00:44  47  0:00:53  458k5k318  0:01:10  439k

fetching path ‘/nix/store/4ffpa8xh8dibjcnlmfhj76l169xbac5x-stdenv-darwin’...

*** Downloading ‘https://cache.nixos.org/nar/16qhvrjbdgf7wx6wvpm2b1lzpvc5h6mh8zxfzk5v6yb23y01qysy.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/4ffpa8xh8dibjcnlmfhj76l169xbac5x-stdenv-darwin’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 6708k  100 6708k    0     0   291k      0  0:00:23  0:00:23 --:--:--  605k   0  0:01:04  0:00:23  0:00:41  835k33  860k

fetching path ‘/nix/store/4i4r2l5x57820701g2715hcnfcrhchmj-openssl-1.0.2n-dev’...
100  9380  100  9380    0     0   1563      0  0:00:06  0:00:06 --:--:--  2550


*** Downloading ‘https://cache.nixos.org/nar/1bs5k5hchw8fqmlbn08g0vshdglmf3hsvc2480bx32dpvi2mllp2.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/4i4r2l5x57820701g2715hcnfcrhchmj-openssl-1.0.2n-dev’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 3916k  100 3916k    0     0   186k      0  0:00:21  0:00:21 --:--:--  398k24  920k

100  212k  100  212k    0     0  72506      0  0:00:03  0:00:03 --:--:-- 60138 0:00:03  0:00:01 39606  0:00:31  0:00:19 1030k

100 7893k  100 7893k    0     0   328k      0  0:00:24  0:00:24 --:--:--  652k 995k24 --8k:--:--  645k110:31  0:00:27  977k

100 9189k  100 9189k    0     0   340k      0  0:00:27  0:00:27 --:--:--  917k01:13  0:00:38  0:00:35 1039k:00: 0:00:20  746k34  

fetching path ‘/nix/store/gff84d2ak3sjqzb23gh8sciv6vxk38kq-hook’...
fetching path ‘/nix/store/qblr84z7kr758c81wl0v905wp0ax6xg4-python3.6-bootstrapped-pip-9.0.1’...
fetching path ‘/nix/store/sp156yqv4q8z9vysxq19yxapnqzji50x-python3.6-setuptools-38.2.3’...
 68 41.9M   68 28.5M    0     0   789k      0  0:00:54  0:00:37  0:00:17 1020k
*** Downloading ‘https://cache.nixos.org/nar/1waj8v4njarcacb7xqqkaby41g27c38g6y9p6c3l6zf2rd5v9z40.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/sp156yqv4q8z9vysxq19yxapnqzji50x-python3.6-setuptools-38.2.3’...

*** Downloading ‘https://cache.nixos.org/nar/02hrirdss54jisadym8pgr4vyvzpx841qabaismh8dzxkn22nkkp.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/gff84d2ak3sjqzb23gh8sciv6vxk38kq-hook’...

*** Downloading ‘https://cache.nixos.org/nar/1jr48impraf5r1bw29x0y79mxs32vbk0axqkwbsdrp3ijp0q5g4l.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/qblr84z7kr758c81wl0v905wp0ax6xg4-python3.6-bootstrapped-pip-9.0.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
 80 41.9M   80 33.6M    0.6M    0     0  1177k 0   808k      0  0:00:44  0:00:     0   819k      0       0  0:01:14  0:00:44  0:043  0:00:01 1041k 0:00:52  0:0100 35.3M  100 35.3M    0     0   753k      0  0:00:48  0:00:48 --:--:--  293k0:09 --  0:00:09 ----:--:--:--:--     0     0-:--     0  0 00   0

fetching path ‘/nix/store/zgqc993647dnyngsa95cgxb0fx2rjfd9-gcc-wrapper-6.4.0’...
100  2392  100  2392    0     0    239      0  0:00:10  0:00:10 --:--:--   448

  0  728k    0     0    0     0      0      0 --:--:--  0:00:10 --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/1j76y7y16nr9bchgz6j6pmswanppv341cz2yzm70hnvgvqh3wqan.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/zgqc993647dnyngsa95cgxb0fx2rjfd9-gcc-wrapper-6.4.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 41.9M  100 41.9M    0     0   842k      0  0:00:51  0:00:51 --:--:-- 2035k
100  6576  100  6576    0     0   6576      0  0:00:01  0:00:01 --:--:--  4314


fetching path ‘/nix/store/8x1rb0lgj5i60hv0dgh5ix0dl6vsn0md-gfortran-wrapper-6.4.0’...
 11  728k   11 86669    0     0   6666      0  0:01:51  0:00:13  0:01:38 17392building path(s) ‘/nix/store/j11mxnx1mn2d2inpxqjypmdrvspk12ih-g++’

*** Downloading ‘https://cache.nixos.org/nar/1nfww3pxyk68bgmlsz9sxd2yy357h90lp019a56yhl7i4inzz3jq.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/8x1rb0lgj5i60hv0dgh5ix0dl6vsn0md-gfortran-wrapper-6.4.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  989k  100  989k    0     0  77980      0  0:00:13  0:00:13 --:--:--  216k

100  728k  100  728k    0     0  53252      0  0:00:14  0:00:14 --:--:--  170k

fetching path ‘/nix/store/jfnja08gy0c83j0i0l62r8hg09i1flh6-python3.6-Cython-0.27.3’...
fetching path ‘/nix/store/k1wydy9va15wfkf7kscid6zfwa5y27z4-python3.6-coverage-4.4.2’...
fetching path ‘/nix/store/mmdlfr5yl30hglb5fqch16hrksz6mgia-python3.6-markupsafe-1.0’...
fetching path ‘/nix/store/bgvk02qlhr62asdfkhh5p1wnd7p6qb5i-python3.6-numpy-1.13.3’...
fetching path ‘/nix/store/500kvqbs1kbkcd7afbs6xd7ca2mf4y9y-python3.6-six-1.11.0’...
100  6652  100  6652    0     0   6652      0  0:00:01  0:00:01 --:--:--  6433


*** Downloading ‘https://cache.nixos.org/nar/0dazvgd2vql6lyx9x81rpy3xz0wxn0ynfw3g72rhyfrjras7dqa5.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/k1wydy9va15wfkf7kscid6zfwa5y27z4-python3.6-coverage-4.4.2’...

*** Downloading ‘https://cache.nixos.org/nar/1pa6398mksw2xr9fbwg2y1nnhalhijin9fz179jy2218ahg9l358.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/jfnja08gy0c83j0i0l62r8hg09i1flh6-python3.6-Cython-0.27.3’...

*** Downloading ‘https://cache.nixos.org/nar/060h6yijw4ng0vrm9g69zm170886q2n0vkpbmgv5s0hpjhwgrvx8.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/500kvqbs1kbkcd7afbs6xd7ca2mf4y9y-python3.6-six-1.11.0’...

*** Downloading ‘https://cache.nixos.org/nar/18d9l91k2iffq2bg8g4kjjc9jxhjfb985i5k1nj05cd0wq7q8xp2.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/bgvk02qlhr62asdfkhh5p1wnd7p6qb5i-python3.6-numpy-1.13.3’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/1nwh5pwbll83923pbcv7ncvamxqk9jgbvg0gnc2mw7qdkvkh1hc8.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/mmdlfr5yl30hglb5fqch16hrksz6mgia-python3.6-markupsafe-1.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 16828  100 16828    0     0  16828      0  0:00:01  0:00:01 --:--:-- 16465

100 18016  100 18016    0     0  18016      0  0:00:01  0:00:01 --:--:-- 17525
  0 2892k    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
fetching path ‘/nix/store/8iv3qz55azg05ylqz5jj0jh8xvnsfgsh-python3.6-Mako-1.0.4’...

*** Downloading ‘https://cache.nixos.org/nar/0fkjvfs2qq9ygp7zyapl6sk56ffmvna28l3zqmlp2gmqxag1fh0b.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/8iv3qz55azg05ylqz5jj0jh8xvnsfgsh-python3.6-Mako-1.0.4’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  5 2892k    50:0  152k    0  0:01 --:-   0   152k      0  0:00:18  0-:--  124k
  7 2333k    7  169k    0     0   169k      0  0:00:13  0:00:01  0:00:12  108k
fetching path ‘/nix/store/a97v49xn768pwnxw0jr0wm4c89q7vjh6-python3.6-nose-1.3.7’...

*** Downloading ‘https://cache.nixos.org/nar/0bv1sap3pcxhh9yq1rlg2sfccpdkqaxmg8hrl5c5g5mz84nfzxxf.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/a97v49xn768pwnxw0jr0wm4c89q7vjh6-python3.6-nose-1.3.7’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  108k  100  108k    0     0   108k      0  0:00:01  0:00:01 --:--:-- 85831

100  197k  100  197k    0     0   197k      0  0:00:01  0:00:01 --:--:--  117k

100 2333k  100 2333k    0     0   583k      0  0:00:04  0:00:04 --:--:--  532k:000  0:00:04  0:00:03  0:00:0  0:00:04  0:00:03  0:00:01  521k:04 3601k1  477k

100 2892k  100 2892k    0     0   723k      0  0:00:04  0:00:04 --:--:--  824k

fetching path ‘/nix/store/vmqhnlgbx65yhvnk75mpvban6kdbg1is-python3.6-scipy-1.0.0’...

*** Downloading ‘https://cache.nixos.org/nar/1v7ahylzfgqiw9qpw6622xhkkp0g7xxz73l0d5vyv7qqhz49sdhy.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/vmqhnlgbx65yhvnk75mpvban6kdbg1is-python3.6-scipy-1.0.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 86.1M  100 86.1M    0     0  1495k      0  0:00:59  0:00:59 --:--:-- 3585k

fetching path ‘/nix/store/61plv8rx9jvjzk8awp7cxv42gy4g41a6-clang-wrapper-4.0.1’...
fetching path ‘/nix/store/plrjckv5f8a7p2ahfa0fyp2ak7p2zrcb-ruby-2.3.5’...
  5 10.6M    5  560k    0     0   560k      0  0:00:19  0:00:01  0:00:18  335k
*** Downloading ‘https://cache.nixos.org/nar/19ir2pd71rx8964ym56nv4abrvkq95z3x4w6702cdihsl66pgim5.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/plrjckv5f8a7p2ahfa0fyp2ak7p2zrcb-ruby-2.3.5’...

*** Downloading ‘https://cache.nixos.org/nar/1kn5vk49j0imvv74lbkqs89fqgb4s9i0hx2vx8hsvr6bmik70w9a.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/61plv8rx9jvjzk8awp7cxv42gy4g41a6-clang-wrapper-4.0.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- -    Time  Current
               -:--:--     0                  Dload  Upload   Total   Spent    Left  Speed
100  6576  100  6576    0     0   6576      0  0:00:01 --:--:--  0:00:01  9095

fetching path ‘/nix/store/ndsv1isl9zkzkw56q4l71x51hrbgn7y1-stdenv-darwin’...

*** Downloading ‘https://cache.nixos.org/nar/0p6nlcl99cjnzz47npzpb8zv2z4gz6wai0lj0x7y3wdk58bvrh1f.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/ndsv1isl9zkzkw56q4l71x51hrbgn7y1-stdenv-darwin’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  9420  100  9420    0     0   9420      0  0:00:01 --:--:--  0:00:01  9792

100 10.6M  100 10.6M    0     0  2173k      0  0:00:05  0:00:05 --:--:-- 2577k

100 3428k  100 3428k    0     0  1142k      0  0:00:03  0:00:03 --:--:--  948k

building path(s) ‘/nix/store/bnj4phyhxr8zsg3w3ddbk9c13scca082-ocl-icd-2.2.10’
unpacking sources
unpacking source archive /nix/store/0g59f3cx8pgz43bdhccr4brlv436zdjq-ocl-icd-2.2.10.tar.gz
source root is ocl-icd-2.2.10
setting SOURCE_DATE_EPOCH to timestamp 1480634984 of file ocl-icd-2.2.10/NEWS
patching sources
configuring
fixing libtool script ./build-aux/ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/bnj4phyhxr8zsg3w3ddbk9c13scca082-ocl-icd-2.2.10
checking for a BSD-compatible install... /nix/store/wg34l54cdqf2qqj86477mxbg5gl4dz6g-coreutils-8.28/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/wg34l54cdqf2qqj86477mxbg5gl4dz6g-coreutils-8.28/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking how to create a pax tar archive... gnutar
checking whether make supports nested variables... (cached) yes
checking for style of include used by make... GNU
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
checking dependency style of clang... none
checking the archiver (ar) interface... ar
checking build system type... x86_64-apple-darwin17.3.0
checking host system type... x86_64-apple-darwin17.3.0
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/80w6gjxb98dfrvxj4d7climx6wnz2hx0-gnused-4.4/bin/sed
checking for grep that handles long lines and -e... /nix/store/vj0jiys5nq5lywgxd63zw21makgd8p86-gnugrep-3.1/bin/grep
checking for egrep... /nix/store/vj0jiys5nq5lywgxd63zw21makgd8p86-gnugrep-3.1/bin/grep -E
checking for fgrep... /nix/store/vj0jiys5nq5lywgxd63zw21makgd8p86-gnugrep-3.1/bin/grep -F
checking for ld used by clang... ld
checking if the linker (ld) is GNU ld... no
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 196608
checking whether the shell understands some XSI constructs... yes
checking whether the shell understands "+="... yes
checking how to convert x86_64-apple-darwin17.3.0 file names to x86_64-apple-darwin17.3.0 format... func_convert_file_noop
checking how to convert x86_64-apple-darwin17.3.0 file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for objdump... no
checking how to recognize dependent libraries... pass_all
checking for dlltool... no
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
checking for -force_load linker flag... yes
checking how to run the C preprocessor... clang -E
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
checking for dlfcn.h... yes
checking for objdir... .libs
checking if clang supports -fno-rtti -fno-exceptions... yes
checking for clang option to produce PIC... -fno-common -DPIC
checking if clang PIC flag -fno-common -DPIC works... yes
checking if clang static flag -static works... no
checking if clang supports -c -o file.o... yes
checking if clang supports -c -o file.o... (cached) yes
checking whether the clang linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin17.3.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking for clang option to accept ISO C89... (cached) none needed
checking whether ln -s works... yes
checking for asciidoc... no
checking for a2x... no
checking for xmlto... no
checking for dlopen in -ldl... yes
checking for stdlib.h... (cached) yes
checking for string.h... (cached) yes
checking OpenCL/opencl.h usability... no
checking OpenCL/opencl.h presence... no
checking for OpenCL/opencl.h... no
checking for inline... inline
checking for size_t... yes
checking for an ANSI C-conforming const... yes
checking whether C compiler accepts -Wno-deprecated-declarations... yes
checking for stdlib.h... (cached) yes
checking for GNU libc compatible malloc... yes
checking for stdlib.h... (cached) yes
checking for GNU libc compatible realloc... yes
checking for strstr... yes
configure: using internal copy of OpenCL headers
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating doc/Makefile
config.status: creating tests/Makefile
config.status: creating OpenCL.pc
config.status: creating ocl-icd.pc
config.status: creating tests/atlocal
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
config.status: executing tests/atconfig commands
building
build flags: SHELL=/nix/store/hiv85an0qyzj6ps88f5pvkbbdj8238nj-bash-4.4-p12/bin/bash
ruby icd_generator.rb --mode database --database ./ocl_interface.yaml \
	
echo "timestamp" > stamp-generator
ruby icd_generator.rb --mode generate --database ./ocl_interface.yaml
echo "timestamp" > stamp-generator-dummy
make  all-recursive
make[1]: Entering directory '/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10'
Making all in .
make[2]: Entering directory '/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10'
/nix/store/hiv85an0qyzj6ps88f5pvkbbdj8238nj-bash-4.4-p12/bin/bash ./libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -Wall  -I/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10/khronos-headers  -Wno-deprecated-declarations   -g -O2 -c -o libOpenCL_la-ocl_icd_loader.lo `test -f 'ocl_icd_loader.c' || echo './'`ocl_icd_loader.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -Wall -I/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10/khronos-headers -Wno-deprecated-declarations -g -O2 -c ocl_icd_loader.c  -fno-common -DPIC -o .libs/libOpenCL_la-ocl_icd_loader.o
ocl_icd_loader.c:41:34: warning: unknown warning group '-Wcpp', ignored [-Wunknown-pragmas]
#  pragma GCC diagnostic ignored "-Wcpp"
                                 ^
In file included from ocl_icd_loader.c:43:
In file included from /private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10/khronos-headers/CL/opencl.h:35:
/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10/khronos-headers/OpenCL/cl.h:698:74: error: expected function body after function declarator
                               cl_command_queue     /* command_queue */) CL_API_SUFFIX__VERSION_2_1;
                                                                         ^
/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10/khronos-headers/OpenCL/cl.h:703:63: error: expected function body after function declarator
                        cl_ulong*       /* host_timestamp */) CL_API_SUFFIX__VERSION_2_1;
                                                              ^
/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10/khronos-headers/OpenCL/cl.h:707:52: error: expected function body after function declarator
               cl_ulong *   /* host_timestamp */)  CL_API_SUFFIX__VERSION_2_1;
                                                   ^
/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10/khronos-headers/OpenCL/cl.h:744:80: error: expected function body after function declarator
                                   cl_int *                 /* errcode_ret */) CL_API_SUFFIX__VERSION_2_0;
                                                                               ^
/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10/khronos-headers/OpenCL/cl.h:788:60: error: expected function body after function declarator
             cl_int *                   /* errcode_ret */) CL_API_SUFFIX__VERSION_2_0;
                                                           ^
/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10/khronos-headers/OpenCL/cl.h:823:60: error: expected function body after function declarator
              size_t *         /* param_value_size_ret */) CL_API_SUFFIX__VERSION_2_0;
                                                           ^
/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10/khronos-headers/OpenCL/cl.h:836:46: error: expected function body after function declarator
           cl_uint          /* alignment */) CL_API_SUFFIX__VERSION_2_0;
                                             ^
/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10/khronos-headers/OpenCL/cl.h:840:48: error: expected function body after function declarator
          void *            /* svm_pointer */) CL_API_SUFFIX__VERSION_2_0;
                                               ^
/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10/khronos-headers/OpenCL/cl.h:846:81: error: expected function body after function declarator
                              cl_int *                       /* errcode_ret */) CL_API_SUFFIX__VERSION_2_0;
                                                                                ^
/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10/khronos-headers/OpenCL/cl.h:889:56: error: expected function body after function declarator
                     cl_int*        /* errcode_ret */) CL_API_SUFFIX__VERSION_2_1;
                                                       ^
/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10/khronos-headers/OpenCL/cl.h:961:48: error: expected function body after function declarator
              cl_int*       /* errcode_ret */) CL_API_SUFFIX__VERSION_2_1;
                                               ^
/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10/khronos-headers/OpenCL/cl.h:978:56: error: expected function body after function declarator
                         const void * /* arg_value */) CL_API_SUFFIX__VERSION_2_0;
                                                       ^
/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10/khronos-headers/OpenCL/cl.h:984:61: error: expected function body after function declarator
                    const void *         /* param_value */) CL_API_SUFFIX__VERSION_2_0;
                                                            ^
/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10/khronos-headers/OpenCL/cl.h:1017:82: error: expected function body after function declarator
                        size_t*                     /* param_value_size_ret */ ) CL_API_SUFFIX__VERSION_2_1;
                                                                                 ^
/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10/khronos-headers/OpenCL/cl.h:1317:49: error: expected function body after function declarator
                 cl_event *        /* event */) CL_API_SUFFIX__VERSION_2_0;
                                                ^
/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10/khronos-headers/OpenCL/cl.h:1327:51: error: expected function body after function declarator
                   cl_event *        /* event */) CL_API_SUFFIX__VERSION_2_0;
                                                  ^
/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10/khronos-headers/OpenCL/cl.h:1337:52: error: expected function body after function declarator
                    cl_event *        /* event */) CL_API_SUFFIX__VERSION_2_0;
                                                   ^
/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10/khronos-headers/OpenCL/cl.h:1347:48: error: expected function body after function declarator
                cl_event *        /* event */) CL_API_SUFFIX__VERSION_2_0;
                                               ^
/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10/khronos-headers/OpenCL/cl.h:1354:50: error: expected function body after function declarator
                  cl_event *        /* event */) CL_API_SUFFIX__VERSION_2_0;
                                                 ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
1 warning and 20 errors generated.
make[2]: *** [Makefile:792: libOpenCL_la-ocl_icd_loader.lo] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10'
make[1]: *** [Makefile:992: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-ocl-icd-2.2.10.drv-0/ocl-icd-2.2.10'
make: *** [Makefile:570: all] Error 2
builder for ‘/nix/store/66nb0njgqksfyz72bcyxizgaqv0h0107-ocl-icd-2.2.10.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/0azbkawd0g29rk0yjqwf0qxacd2aprpb-python3.6-libgpuarray-0.6.9.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/apadbpbbc6gfxzqpbam62bydqs8vxynz-python3.6-Theano-0.9.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/apadbpbbc6gfxzqpbam62bydqs8vxynz-python3.6-Theano-0.9.0.drv’ failed
/nix/var/nix/profiles/default/bin/nix-shell: failed to build all dependencies
```

### Steps to reproduce



## Technical details

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.3.0, macOS 10.13.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixpkgs-18.03pre122117.14df60d0db9"`
 - channels(dom): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33073
