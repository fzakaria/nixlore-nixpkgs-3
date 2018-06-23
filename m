From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] llvmPackages_{38,39}: musl compat, minor cleanup
Date: Sat, 23 Jun 2018 20:25:29 +0000
Message-ID: <42452.c399707779@nixpkgs.nixlore.dev>
In-Reply-To: <42452@nixpkgs.nixlore.dev>
References: <42452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42452#issuecomment-399707779
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuild script says these are the jobs that will be rebuilt: (I wanted to get clearer idea of the 11-100 darwin tag):

```
Estimating rebuild amount by counting changed Hydra jobs.
     25 x86_64-darwin
     17 x86_64-linux

atom-beta.x86_64-linux                                                        /nix/store/0ppz8m30cffbqlcwr806ax51f00zsg5b-atom-beta-1.28.0-beta3
atom.x86_64-linux                                                             /nix/store/6xkw6svhqsvqfqr8wfbz8i18wy42i7lr-atom-1.27.2
clang_38.x86_64-darwin                                                        info=/nix/store/rxqz485j6hdkcq96nb4gpachwmkb3d9m-clang-wrapper-3.8.1-info;man=/nix/store/vygx2gjzs3wakqj1jyw51j75l9abd9aa-clang-wrapper-3.8.1-man;/nix/store/vxw003ns8lk1f08argabc84znvpl4yf7-clang-wrapper-3.8.1
clang_38.x86_64-linux                                                         info=/nix/store/ijgmsr9sfr3l10gsyvh4k7c3167f3n2w-clang-wrapper-3.8.1-info;man=/nix/store/rrg0zahrvmqlksdndqm1r7anp5cc4xsj-clang-wrapper-3.8.1-man;/nix/store/znayzw0hsmdr5qgds9z8ggdwvfafdbb3-clang-wrapper-3.8.1
clang_39.x86_64-darwin                                                        info=/nix/store/1ad6rzxyf8vfijxqqsva83fa7hxqhi6h-clang-wrapper-3.9.1-info;man=/nix/store/vmf2xsqag1v7w1yial66mi6ff60b42qg-clang-wrapper-3.9.1-man;/nix/store/q8iw5l010kzds6qfb0agq77j5bk5lq8x-clang-wrapper-3.9.1
gitAndTools.git-annex-metadata-gui.x86_64-linux                               /nix/store/1wd3jfgzxz004wkpjk5gr35b4c8zsfnr-git-annex-metadata-gui-0.2.0
gwyddion.x86_64-linux                                                         /nix/store/wcvlgr8nry3pc33b8gmkb774crvy4kp7-gwyddion-18.09.git.ce8d73e11f9
haskellPackages.GlomeVec.x86_64-darwin                                        doc=/nix/store/4vbmz3zgl186rz9jn0927v7bywanhdk0-GlomeVec-0.2-doc;/nix/store/7dpswprr57lva1v2dldx6z4hqjs1wsfn-GlomeVec-0.2
haskellPackages.spaceprobe.x86_64-darwin                                      doc=/nix/store/nwhldsn7r4xrqc562a65r14b68a7xsc2-spaceprobe-0.3.0-doc;/nix/store/605dgrxj4riapba6cxvhacxdcbck6ygn-spaceprobe-0.3.0
highlight.x86_64-darwin                                                       /nix/store/hln7c5rm8im482c87jjrnqkrg1j4wv7h-highlight-3.43
irods-icommands.x86_64-linux                                                  /nix/store/c5byyw06mknx76zfir566kzj6gpmjjrr-irods-icommands-4.2.2
irods.x86_64-linux                                                            /nix/store/94n1hfp4v0rzrbwwhbs0a4c7d0a6g94x-irods-4.2.2
julia.x86_64-darwin                                                           /nix/store/6r83ngqip10m27vd5y7i34836g99cnym-julia-0.6.2
julia_05.x86_64-darwin                                                        /nix/store/l7qcik01ghk34p5hnz74325b4r66hd9l-julia-0.5.2
julia_06.x86_64-darwin                                                        /nix/store/6r83ngqip10m27vd5y7i34836g99cnym-julia-0.6.2
kdevelop.x86_64-linux                                                         /nix/store/bzcribink830s9nfv9m7mq88czg7vmya-kdevelop-5.1.2
libbap.x86_64-darwin                                                          /nix/store/ykv8xk4vk80hcxrp5b2dgwa0i1mymlpq-libbap-master-2018-03-01
libmodsecurity.x86_64-darwin                                                  /nix/store/wvvm81d997r4v1fg3lkrspbwfyyd9ixb-libmodsecurity-3.0.0
llvm_38.x86_64-darwin                                                         /nix/store/kspr9mxl6lgkwv1brzbwxm6wih2vl7by-llvm-3.8.1
llvm_39.x86_64-darwin                                                         lib=/nix/store/291nj8v7q99yf9x5sshms5ypb0l4lgv5-llvm-3.9.1-lib;/nix/store/0dl94isqxs1v5216njppkavpi2ff0jpc-llvm-3.9.1
openmw-tes3mp.x86_64-linux                                                    /nix/store/pw1scdb314xxbnjqhzjnf712ppb8zpfw-tes3mp-0.6.0
osquery.x86_64-linux                                                          /nix/store/i5r9s3yq9fikggviaqvx6156giv7mgja-osquery-3.2.8
plm.x86_64-darwin                                                             /nix/store/r5gc03z4w9dmk5gzi9s04pdzwb3fp3vm-plm-2-5
pony-stable.x86_64-darwin                                                     /nix/store/c8zl07jfyws0cczi98lhzndhwswqbpby-pony-stable-0.1.3
ponyc.x86_64-darwin                                                           /nix/store/81w64z73xfpzmr771b21chr4km1adxgj-ponyc-0.23.0
python27Packages.bap.x86_64-darwin                                            /nix/store/i599vlw4mhjqff0lfxk98gdix5d2zmna-python2.7-bap-1.3.1
python27Packages.jupyterlab_launcher.x86_64-darwin                            /nix/store/p2vfwpc6pyfnfmnsypjmz3345pa4gf8g-python2.7-jupyterlab_launcher-0.11.0
python27Packages.jupyterlab_launcher.x86_64-linux                             /nix/store/4v2vjhhv3knv0i56l3x13wrng81c73fh-python2.7-jupyterlab_launcher-0.11.0
python36Packages.bap.x86_64-darwin                                            /nix/store/gdbl3nvlvnv279knr42v9k7z8nnvp191-python3.6-bap-1.3.1
python36Packages.git-annex-adapter.x86_64-darwin                              /nix/store/rrvxbdyfaf81d8vkyg86l3gjfhd4plbz-python3.6-git-annex-adapter-0.2.0
python36Packages.git-annex-adapter.x86_64-linux                               /nix/store/jw4gjxnw4hvfrjkb9nf131gifg7vw5lk-python3.6-git-annex-adapter-0.2.0
python36Packages.jupyterlab.x86_64-darwin                                     /nix/store/pm43v2g0ynfnrmw49n1rmvh85dxf226k-python3.6-jupyterlab-0.32.1
python36Packages.jupyterlab.x86_64-linux                                      /nix/store/ciadabq2d6hv5psw20xhr48l8sl9jv4f-python3.6-jupyterlab-0.32.1
python36Packages.jupyterlab_launcher.x86_64-darwin                            /nix/store/66kwr12m0dhki5y4kvjns0i2slldmpkb-python3.6-jupyterlab_launcher-0.11.0
python36Packages.jupyterlab_launcher.x86_64-linux                             /nix/store/fr6nrry06vaiini2pz4li3l7971fvlgl-python3.6-jupyterlab_launcher-0.11.0
ripser.x86_64-linux                                                           /nix/store/69w1sg1f2z9p95a7gzs7b1q0p2b1bbyj-ripser-18.09.git.ce8d73e11f9
terra.x86_64-linux                                                            bin=/nix/store/00722iikn8ki3hbrlffnlgdcn3bl290q-terra-git-2016-06-09-bin;dev=/nix/store/57cn7iap8im9n54apyqg1s6bl97mcj68-terra-git-2016-06-09-dev;/nix/store/iaaf2fy6af4lh05x8d7yd51ckxc1djgv-terra-git-2016-06-09;static=/nix/store/j152sp2nim1an2zq4lz6121wlmlwispr-terra-git-2016-06-09-static
tests.cc-wrapper-clang-39.x86_64-darwin                                       /nix/store/xsmdfv9d397nsbd823m2r7sd778rml0c-cc-wrapper-test
tests.cc-wrapper-libcxx-39.x86_64-darwin                                      /nix/store/xsmdfv9d397nsbd823m2r7sd778rml0c-cc-wrapper-test
tests.cc-wrapper-libcxx-39.x86_64-linux                                       /nix/store/51k7swv4m5jr5mpidn275q4fhp0hg50z-cc-wrapper-test
valgrind-light.x86_64-darwin                                                  dev=/nix/store/b0w652f2fzg8mryxkx4r0w613wq4wsiw-valgrind-3.13.0-dev;doc=/nix/store/2g9k9772551cx099gr327w4026jx4clw-valgrind-3.13.0-doc;man=/nix/store/vb6shg00dxf8cr3ddyf2idlg4lhv45dv-valgrind-3.13.0-man;/nix/store/2sp9jbhx4d3dql55kc630ys05g5s666x-valgrind-3.13.0
valgrind.x86_64-darwin                                                        dev=/nix/store/gvf83www9jpy9m2j8r8rhwiacfjss44w-valgrind-3.13.0-dev;doc=/nix/store/hg9pnlvalqvw1zvb2qi4x546xn3wh26q-valgrind-3.13.0-doc;man=/nix/store/3bj1p2y6p42vhkg3v3hj0953x3ghj4r9-valgrind-3.13.0-man;/nix/store/nq34ihx5z6k1gjyq5rhafjainzimihrl-valgrind-3.13.0
```
