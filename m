From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `emacsWithPackages` is broken after staging merge
Date: Wed, 03 Jan 2018 17:29:56 +0000
Message-ID: <33380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33380
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After the merge (804285f589ded484b530750dd1ec03b9052bcdac) , the `emacs-packages-deps` expression doesn't contain the packages it's supposed to.  Given:
```
bash-4.4$ nix-shell --packages 'emacsWithPackages (p: with p.melpaPackages; [use-package])' --no-build-output --command "emacs --no-window-system --quick --batch --eval \"(require 'use-package)\""
these derivations will be built:
  /nix/store/bwbcdh9mm1g80v987jzhznk0d505xfp2-source.drv
  /nix/store/7hhm33y5acx5kycbmhiw3ird4r6c8bg1-bind-key.drv
  /nix/store/lpb335kwhdh64fis8651651d1awm3bd0-source.drv
  /nix/store/i3hgq5s56q3kl6ak1qvrlf07lj76if4g-emacs-bind-key-2.3.drv
  /nix/store/sadf8kcvcwv7c3jngps8i6jql5brn9ym-use-package.drv
  /nix/store/548srbnn1g17ygywihmcxiav3n02dalv-emacs-use-package-20171226.1104.drv
  /nix/store/448pmsj01qacjqwjma1nz838xmy61d7h-emacs-packages-deps.drv
  /nix/store/9iynl1v25sd99xmdzzg6p60inksli97s-emacs-with-packages-25.3.drv
these paths will be fetched (2.80 MiB download, 16.61 MiB unpacked):
  /nix/store/2k3ypswqnal6zv2ckn51j0ssn90ks571-bash-4.4-p12-dev
  /nix/store/2vjqbj1x13lbr0plbhav95sll7bpvd01-package-build.el
  /nix/store/6zwsh2kqd217pz64pgc59qiv339hb25h-lndir-1.0.3
  /nix/store/71vam18l4f9dqsr1j3b327vny0brw4l0-stdenv
  /nix/store/76qi8nzm4xdybm8hjihnm37r5354fls1-bash-4.4-p12-doc
  /nix/store/7ad76l8wpycsis2vwsrv5g369d2w3fh5-hook
  /nix/store/7mvik85jvr1bk365w0b96py7gh5whknp-libssh2-1.8.0-dev
  /nix/store/9gczj6cy91b1r2amddd1hmb1ndbqlv7c-bash-4.4-p12-info
  /nix/store/bsar1wxr6zwdpyxakj2zr8bw0bgx2qjd-nghttp2-1.24.0-dev
  /nix/store/byn1pq0478jysmzwxrx3i3jq37gbxjh3-libev-4.24
  /nix/store/dqi3l71aaq9c57zab80lr0gqhyzafl3z-libkrb5-1.15.2-dev
  /nix/store/fz30x4i97xazqq0k1ikjmdvfg04afa54-mirrors-list
  /nix/store/h4k5gic7mmbqajnn8syyggnqxn9ikppa-hook
  /nix/store/hgc3ff3alqp5k2nz0hg6h1v0sl6bc0bw-paxctl-0.9
  /nix/store/hyvx7snw08jphdq86wxxzxm78w3g2bz1-patchelf-0.9
  /nix/store/jkc61h5hhs34h224609p9yl71r0yl7ki-gnumake-4.2.1
  /nix/store/ln68xrfb6dbf6c6ysq37m3nnfy0x8qf7-texinfo-6.5
  /nix/store/manx1m64k23h5gfpap8g9f825llcvaiz-curl-7.57.0-dev
  /nix/store/vp5gl5qyidyw2hvs3p7gqfdlfs1ddaip-nghttp2-1.24.0
  /nix/store/wi3nvx5h35qmsyasgikcz0lfwyc14lgw-nghttp2-1.24.0-bin
  /nix/store/x4085dqn2v1psvkiww5wn69wnvxd7niq-stdenv
  /nix/store/xm63bvr73634g02bjp8hn6w3jni1qir8-c-ares-1.13.0
  /nix/store/zvqwq23yh7rdl8id3a4j6iam8gjb87sk-bash-4.4-p12-man
fetching path ‘/nix/store/76qi8nzm4xdybm8hjihnm37r5354fls1-bash-4.4-p12-doc’...
fetching path ‘/nix/store/9gczj6cy91b1r2amddd1hmb1ndbqlv7c-bash-4.4-p12-info’...
fetching path ‘/nix/store/zvqwq23yh7rdl8id3a4j6iam8gjb87sk-bash-4.4-p12-man’...
fetching path ‘/nix/store/2k3ypswqnal6zv2ckn51j0ssn90ks571-bash-4.4-p12-dev’...
fetching path ‘/nix/store/xm63bvr73634g02bjp8hn6w3jni1qir8-c-ares-1.13.0’...
fetching path ‘/nix/store/jkc61h5hhs34h224609p9yl71r0yl7ki-gnumake-4.2.1’...
fetching path ‘/nix/store/7ad76l8wpycsis2vwsrv5g369d2w3fh5-hook’...
fetching path ‘/nix/store/byn1pq0478jysmzwxrx3i3jq37gbxjh3-libev-4.24’...
fetching path ‘/nix/store/dqi3l71aaq9c57zab80lr0gqhyzafl3z-libkrb5-1.15.2-dev’...
fetching path ‘/nix/store/7mvik85jvr1bk365w0b96py7gh5whknp-libssh2-1.8.0-dev’...
fetching path ‘/nix/store/h4k5gic7mmbqajnn8syyggnqxn9ikppa-hook’...
fetching path ‘/nix/store/6zwsh2kqd217pz64pgc59qiv339hb25h-lndir-1.0.3’...
fetching path ‘/nix/store/fz30x4i97xazqq0k1ikjmdvfg04afa54-mirrors-list’...
fetching path ‘/nix/store/vp5gl5qyidyw2hvs3p7gqfdlfs1ddaip-nghttp2-1.24.0’...
fetching path ‘/nix/store/2vjqbj1x13lbr0plbhav95sll7bpvd01-package-build.el’...
fetching path ‘/nix/store/hyvx7snw08jphdq86wxxzxm78w3g2bz1-patchelf-0.9’...
fetching path ‘/nix/store/hgc3ff3alqp5k2nz0hg6h1v0sl6bc0bw-paxctl-0.9’...
fetching path ‘/nix/store/ln68xrfb6dbf6c6ysq37m3nnfy0x8qf7-texinfo-6.5’...
fetching path ‘/nix/store/wi3nvx5h35qmsyasgikcz0lfwyc14lgw-nghttp2-1.24.0-bin’...
fetching path ‘/nix/store/71vam18l4f9dqsr1j3b327vny0brw4l0-stdenv’...
fetching path ‘/nix/store/x4085dqn2v1psvkiww5wn69wnvxd7niq-stdenv’...
fetching path ‘/nix/store/bsar1wxr6zwdpyxakj2zr8bw0bgx2qjd-nghttp2-1.24.0-dev’...
fetching path ‘/nix/store/manx1m64k23h5gfpap8g9f825llcvaiz-curl-7.57.0-dev’...
building path(s) ‘/nix/store/gavg06xrqiwlj2bm9s225dp9y2lqikdw-bind-key’
building path(s) ‘/nix/store/yk8gs4zxglwscii71p95v083bxd5hrx0-source’
building path(s) ‘/nix/store/9adxbk96bfplcfvsz6hhidbr89z4rnh7-source’
building path(s) ‘/nix/store/bbsbyb6vnndx9bpq6xka2xk8d7xd0fkl-use-package’
building path(s) ‘/nix/store/0886jpz11381mwyiqn8jw72d28pyxf9x-emacs-bind-key-2.3’
building path(s) ‘/nix/store/vxp8fbx3s3rqdd4cxf0hlrh79vxfrazm-emacs-use-package-20171226.1104’
building path(s) ‘/nix/store/4z8907fnnsjvwwinsvfl3v8p60rxaxav-emacs-packages-deps’
building path(s) ‘/nix/store/ncbkjy8akdpgg3g0479ydlni85h03hyc-emacs-with-packages-25.3’
Cannot open load file: No such file or directory, use-package
```
The problem is:
```
bash-4.4$ find /nix/store/4z8907fnnsjvwwinsvfl3v8p60rxaxav-emacs-packages-deps
/nix/store/4z8907fnnsjvwwinsvfl3v8p60rxaxav-emacs-packages-deps
/nix/store/4z8907fnnsjvwwinsvfl3v8p60rxaxav-emacs-packages-deps/bin
/nix/store/4z8907fnnsjvwwinsvfl3v8p60rxaxav-emacs-packages-deps/share
/nix/store/4z8907fnnsjvwwinsvfl3v8p60rxaxav-emacs-packages-deps/share/emacs
/nix/store/4z8907fnnsjvwwinsvfl3v8p60rxaxav-emacs-packages-deps/share/emacs/site-lisp
/nix/store/4z8907fnnsjvwwinsvfl3v8p60rxaxav-emacs-packages-deps/share/emacs/site-lisp/site-start.el
/nix/store/4z8907fnnsjvwwinsvfl3v8p60rxaxav-emacs-packages-deps/share/emacs/site-lisp/site-start.elc
```
Whereas for a successful install:
```
bash-4.4$ nix-shell --packages 'emacsWithPackages (p: with p.melpaPackages; [use-package])' --no-build-output --command "emacs --no-window-system --quick --batch --eval \"(require 'use-package)\""
these derivations will be built:
  /nix/store/0j4gscidci5myz0yvws1v5g37ysq0mah-emacs-bind-key-2.3.drv
  /nix/store/yhsx8l4jmcqh8jpck9s1va69gvqjvjr0-emacs-use-package-20171226.1104.drv
  /nix/store/c8s8hwy2r9l700z4s83fwgpinj4w0dc5-emacs-packages-deps.drv
  /nix/store/ikhrzvzbi675bln6xlhk9wg39sdlq520-emacs-with-packages-25.3.drv
these paths will be fetched (43.84 MiB download, 140.12 MiB unpacked):
  /nix/store/3lhwbppsg4cw6dil4q5g4cj4mrm0k8y4-bash-4.4-p12-doc
  /nix/store/64dwkkk6s3lfsysdbv065gxxbhr3v604-bash-4.4-p12-man
  /nix/store/7iw6c6nx7spzsp92pqq5qnd7d8jvbdl8-gnutar-1.30
  /nix/store/92cdms75qnqh3hf39wbxra60bxdah9mq-gnumake-4.2.1
  /nix/store/a8qynfkz757s86v3khz7w4rpfbfvn0j1-stdenv
  /nix/store/ajiwrzg6nz9xpifr91wp14cy8al7s4df-diffutils-3.6
  /nix/store/av1273zzfy97v1cw9izlm0m8g343r80l-ed-1.14.2
  /nix/store/ckp5zsf1cdl6gizpmrngzfwh18xhh7hc-stdenv
  /nix/store/cmkrhh1z4lf38c5hk5baihma9szrgx04-dconf-0.26.1-lib
  /nix/store/gj593cr0hzbwy93wz70g6whpf343dwhl-bash-4.4-p12-info
  /nix/store/irwrb341fpqd2lj22j13ffsxcjhayv1m-patch-2.7.5
  /nix/store/jwgh3raqxgw1zzcbr19zwfypjahnhhj3-texinfo-6.5
  /nix/store/l2kwflqxmpyzglk6xwcj3sbdrprdmcng-hook
  /nix/store/m70yrlkgj5qh0pi006hbyy93rf4778r1-hook
  /nix/store/n2p15qg4lxgq0xkfrgqqfgpwkmd3295d-findutils-4.6.0
  /nix/store/n5rsq2cxj7lp4gynkvqrp0xkf78f1ni6-gnused-4.4
  /nix/store/n7l459d0f28lmdirr1wlzkdi7151jhqk-patchelf-0.9
  /nix/store/q7p8jaiymb1k4n44l31xdm753j79h7l5-paxctl-0.9
  /nix/store/syarhlj89v0gr1ryr6c9cgy99n03h06s-emacs-25.3
  /nix/store/w1cddj0qc3ximvpwrn28rig7wq99ajd7-gawk-4.2.0
  /nix/store/w5ym5x428kamwri5ag63gwii6pg9yv7p-bash-4.4-p12-dev
fetching path ‘/nix/store/3lhwbppsg4cw6dil4q5g4cj4mrm0k8y4-bash-4.4-p12-doc’...
fetching path ‘/nix/store/gj593cr0hzbwy93wz70g6whpf343dwhl-bash-4.4-p12-info’...
fetching path ‘/nix/store/64dwkkk6s3lfsysdbv065gxxbhr3v604-bash-4.4-p12-man’...
fetching path ‘/nix/store/w5ym5x428kamwri5ag63gwii6pg9yv7p-bash-4.4-p12-dev’...
fetching path ‘/nix/store/cmkrhh1z4lf38c5hk5baihma9szrgx04-dconf-0.26.1-lib’...
fetching path ‘/nix/store/ajiwrzg6nz9xpifr91wp14cy8al7s4df-diffutils-3.6’...
fetching path ‘/nix/store/av1273zzfy97v1cw9izlm0m8g343r80l-ed-1.14.2’...
fetching path ‘/nix/store/n2p15qg4lxgq0xkfrgqqfgpwkmd3295d-findutils-4.6.0’...
fetching path ‘/nix/store/w1cddj0qc3ximvpwrn28rig7wq99ajd7-gawk-4.2.0’...
fetching path ‘/nix/store/syarhlj89v0gr1ryr6c9cgy99n03h06s-emacs-25.3’...
fetching path ‘/nix/store/92cdms75qnqh3hf39wbxra60bxdah9mq-gnumake-4.2.1’...
fetching path ‘/nix/store/n5rsq2cxj7lp4gynkvqrp0xkf78f1ni6-gnused-4.4’...
fetching path ‘/nix/store/7iw6c6nx7spzsp92pqq5qnd7d8jvbdl8-gnutar-1.30’...
fetching path ‘/nix/store/m70yrlkgj5qh0pi006hbyy93rf4778r1-hook’...
fetching path ‘/nix/store/irwrb341fpqd2lj22j13ffsxcjhayv1m-patch-2.7.5’...
fetching path ‘/nix/store/n7l459d0f28lmdirr1wlzkdi7151jhqk-patchelf-0.9’...
fetching path ‘/nix/store/l2kwflqxmpyzglk6xwcj3sbdrprdmcng-hook’...
fetching path ‘/nix/store/q7p8jaiymb1k4n44l31xdm753j79h7l5-paxctl-0.9’...
fetching path ‘/nix/store/jwgh3raqxgw1zzcbr19zwfypjahnhhj3-texinfo-6.5’...
fetching path ‘/nix/store/a8qynfkz757s86v3khz7w4rpfbfvn0j1-stdenv’...
fetching path ‘/nix/store/ckp5zsf1cdl6gizpmrngzfwh18xhh7hc-stdenv’...
building path(s) ‘/nix/store/f249r229hjy2by03p3ssy265vg6b4sz8-emacs-bind-key-2.3’
building path(s) ‘/nix/store/hrbc1ixpcaixca5dqja2lj8dd3dfwf5r-emacs-use-package-20171226.1104’
building path(s) ‘/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps’
building path(s) ‘/nix/store/gglvn64f7lf5v2h8rxbn1lx9gvh8rsz0-emacs-with-packages-25.3’
```
With:
```
bash-4.4$ find /nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/bin
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/bin/.emacs-25.3-wrapped
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/bin/ctags
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/bin/ebrowse
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/bin/emacs
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/bin/emacs-25.3
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/bin/emacsclient
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/bin/etags
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/bin/.ctags-wrapped
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/bin/.ebrowse-wrapped
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/bin/.emacsclient-wrapped
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/bin/.etags-wrapped
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/bin/.emacs-wrapped
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/use-package-20171226.1104
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/use-package-20171226.1104/use-package-autoloads.el
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/use-package-20171226.1104/use-package-bind-key.el
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/use-package-20171226.1104/use-package-core.el
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/use-package-20171226.1104/use-package-delight.el
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/use-package-20171226.1104/use-package-diminish.el
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/use-package-20171226.1104/use-package-ensure.el
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/use-package-20171226.1104/use-package-jump.el
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/use-package-20171226.1104/use-package-lint.el
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/use-package-20171226.1104/use-package.el
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/use-package-20171226.1104/use-package-pkg.el
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/use-package-20171226.1104/use-package.info
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/use-package-20171226.1104/dir
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/use-package-20171226.1104/use-package-bind-key.elc
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/use-package-20171226.1104/use-package-core.elc
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/use-package-20171226.1104/use-package-delight.elc
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/use-package-20171226.1104/use-package-diminish.elc
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/use-package-20171226.1104/use-package-ensure.elc
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/use-package-20171226.1104/use-package-jump.elc
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/use-package-20171226.1104/use-package-lint.elc
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/use-package-20171226.1104/use-package.elc
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/bind-key-2.3
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/bind-key-2.3/bind-key-autoloads.el
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/bind-key-2.3/bind-key.el
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/bind-key-2.3/bind-key-pkg.el
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/elpa/bind-key-2.3/bind-key.elc
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/subdirs.el
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/site-start.el
/nix/store/7911wbhpyx1s718xk6vq5g4vl1xprigb-emacs-packages-deps/share/emacs/site-lisp/site-start.elc
```
### Steps to reproduce
A self-contained test is:
```
nix-shell --packages 'emacsWithPackages (p: with p.melpaPackages; [use-package])' --no-build-output --command "emacs --no-window-system --quick --batch --eval \"(require 'use-package)\""
```
If that produces the output:
```
Cannot open load file: No such file or directory, use-package
```
then there's a problem.
## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.10, NixOS, 18.03.git.b907168 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `""`
 - channels(mdorman): `""`
 - nixpkgs: `/var/nixup/nixpkgs`

I haven't been able to bisect the problem more precisely yet.  @Ericson2314 broke the expression in exactly the same way in https://github.com/NixOS/nixpkgs/issues/27873

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33380
