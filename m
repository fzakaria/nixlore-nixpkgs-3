From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cvs login on HighSierra gives Illegal instruction: 4
Date: Thu, 08 Mar 2018 16:15:17 +0000
Message-ID: <36532.c371536605@nixpkgs.nixlore.dev>
In-Reply-To: <36532@nixpkgs.nixlore.dev>
References: <36532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36532#issuecomment-371536605
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-env -e cvs
[...]
$ nix-collect-garbage -d
[...]
$ ls /nix/store | grep cvs
8xxz9kh19cvsi0q79f0jdpqzpkik42py-stdenv-darwin-boot-0.drv
$ nix-shell --pure -p cvs
these paths will be fetched (141.03 MiB download, 770.96 MiB unpacked):
  /nix/store/0igxxngigjgfkgg3cw547n92b8bpg6b1-stdenv-darwin
  /nix/store/3d3bvqx5bcn2al4ybly97i06329rrfi0-findutils-4.6.0
  /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin
  /nix/store/53h1zds6q5k4ab4l7430fbddn0l0iq1c-clang-wrapper-5.0.1
  /nix/store/5lwbrfy07awynp7yhlsr99zypl6gbgv6-gettext-0.19.8
  /nix/store/5q6mgrw5a1qh0i548y93gs8ibsnhabbd-gnugrep-3.1
  /nix/store/604bg1dr6f8hfip28llsvpc5qgabhx5h-ncurses-6.0-20171125-dev
  /nix/store/6r5bk2qiq7m6n1fr7khf7p1xz26l2lqy-clang-5.0.1-lib
  /nix/store/9b61fcs1x5li2aqpc8dapskq7hxfmxya-gnumake-4.2.1
  /nix/store/9s1nrrx0vls9f42p3dkvwkg6lx5r1rry-ncurses-6.0-20171125-man
  /nix/store/a67rhbgwb41j11j6mgww3y0gq4pg0lmp-ncurses-6.0-20171125
  /nix/store/bp4wpihp8ndfpw65hsch6gpqhddys9sv-patch-2.7.6
  /nix/store/bsvyad86s0cwh2cz9gp20k2x4nf5nyiz-diffutils-3.6
  /nix/store/c1bxcpmlm2an3aklvqrbbfwdg23r4fzk-xz-5.2.3-bin
  /nix/store/cjhrjh6brgy1wahgbh5wqrflnb447bf8-cctools-binutils-darwin-wrapper
  /nix/store/cnc0bkx679bir5911vjkhbmgzz01dw50-zlib-1.2.11-dev
  /nix/store/f8da55bsvwv29w4r9dldmrbrvlw8f24a-gawk-4.2.0
  /nix/store/insiq14mv3l2lsb90d8671qqda9i75d4-clang-5.0.1
  /nix/store/jv681nlxmqsvk41ka2kb6zm8snyiki1y-bash-4.4-p12-man
  /nix/store/jylsxr4i09pxyad0lywnqxc4jbxa6ssc-cctools-port-895
  /nix/store/jz3h6da6i13h5z3g7l2p95a2cxca0yns-expand-response-params
  /nix/store/l92zd2hg7wm4sh3hyn3hhmjb9gcq5fsa-bzip2-1.0.6.0.1-bin
  /nix/store/lyf15gh43fipj609m0348lyr09bby1di-binutils-2.28.1
  /nix/store/nwj6x1d0bz45nzsch3rhnfa5wi4kf4nk-gnutar-1.30
  /nix/store/p84kyp3d85ffby0blfa0mdvxalq0nd37-llvm-5.0.1-lib
  /nix/store/q57isl26gm85jsqwkyr61p78n3brgq4x-gzip-1.9
  /nix/store/qkkpxwv628hv97izvp8a3cgdapf9k4j6-libiconv-osx-10.11.6
  /nix/store/qn6cqb945jbp1b72bpg9ywrfi5w63ynn-bash-4.4-p12-doc
  /nix/store/qygw1m2xnijiwc3aiav6513sgyii0yqw-cvs-1.12.13
  /nix/store/r383pjg0ck57kl3z2afmy9pqkyllxj60-llvm-5.0.1
  /nix/store/ri8sf6v8h1wiarw0h4s7gnymkxymvfn5-ed-1.14.2
  /nix/store/s0bfcdb31snp3n08mr5nvv49lss3xgwk-libffi-3.2.1
  /nix/store/sffgsvg1p9pkkp0di5m936wnpblpgb77-gnused-4.4
  /nix/store/wwr6a7zjlg5011bxlw5bb39n5g2p14pc-xz-5.2.3
  /nix/store/yhlj4s0mq2m788a7jx0p5lrpapngknv7-bash-4.4-p12-info
  /nix/store/yv52w90iqlf448vl4z4k2lqvp01hr0lk-adv_cmds-osx-10.5.8-locale
  /nix/store/yz9y13b244lx3w2mmv19fwq99by549pl-bzip2-1.0.6.0.1
  /nix/store/z4mfykv0p8zf9ijgy0i5v33svvm1xbn8-bash-4.4-p12-dev
fetching path ‘/nix/store/qn6cqb945jbp1b72bpg9ywrfi5w63ynn-bash-4.4-p12-doc’...
fetching path ‘/nix/store/yhlj4s0mq2m788a7jx0p5lrpapngknv7-bash-4.4-p12-info’...
fetching path ‘/nix/store/jv681nlxmqsvk41ka2kb6zm8snyiki1y-bash-4.4-p12-man’...
fetching path ‘/nix/store/yv52w90iqlf448vl4z4k2lqvp01hr0lk-adv_cmds-osx-10.5.8-locale’...
fetching path ‘/nix/store/z4mfykv0p8zf9ijgy0i5v33svvm1xbn8-bash-4.4-p12-dev’...
fetching path ‘/nix/store/qygw1m2xnijiwc3aiav6513sgyii0yqw-cvs-1.12.13’...
fetching path ‘/nix/store/bsvyad86s0cwh2cz9gp20k2x4nf5nyiz-diffutils-3.6’...
fetching path ‘/nix/store/3d3bvqx5bcn2al4ybly97i06329rrfi0-findutils-4.6.0’...
[...]
[nix-shell:~]$ cvs login
Illegal instruction: 4
```
