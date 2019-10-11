From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Fri, 11 Oct 2019 10:32:51 +0000
Message-ID: <70352.c541010887@nixpkgs.nixlore.dev>
In-Reply-To: <70352@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#issuecomment-541010887
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just because upstream feels that systemd needs to be docker replacement doesn't mean we have to impose that bloat on our users.

__I can not stress this enough: nixos already ships `machinectl`, `nspawn` & `machined` by default. You already ship this bloat, but with a regression, as you do no ship the single component which is missing to make `machined`/`machinectl` any usable, because there is no official way of importing images! If you wish to make an argument about this then stop shipping broken bloat!__

> Let's have a look at the dependencies of gpg:

Let's have a look at the dependencies of `systemd` from this pr:
```
/nix/store/08al8hwj0hvqahb0yibslsmsvj50b1qz-acl-2.2.53                  	 107.3K
/nix/store/0m9rsg8dqsr7pq0i42qr6in8lfrqqyvn-libcap-2.27-lib             	  26.3K
/nix/store/0ni6d49nci8vpzxr7672qjwr6f5c5kc4-util-linux-2.33.2           	   1.6M
/nix/store/0waqa7f6l0lzxk815ir633gaq0mas445-libidn2-2.2.0               	 209.3K
/nix/store/1a037dsgz0615j1hf9nshmpykc7qj39l-libtasn1-4.14               	  87.7K
/nix/store/22mmqqgdhzrs7l9vv324knbsz4zbwycp-libksba-1.3.5               	 256.3K
/nix/store/234i6czbva9dzwv3y4w0z9rr5p72m4g6-npth-1.6                    	  48.6K
/nix/store/2p33f8vmb094grg691f8w50gzpp7x884-libnftnl-1.1.4              	 273.6K
/nix/store/38jvvx3z7cz8k58v535r4sbswgp07yaw-cracklib-2.9.7              	   9.5M
/nix/store/440vkrx6mf7v4j4z88vjcp6pavk05lig-bzip2-1.0.6.0.1-bin         	  68.4K
/nix/store/4ad65dga6w342wh9brlxdxwca0l31n33-audit-2.8.5                 	 304.2K
/nix/store/5dn03xfw3wimm78nfpg67p1zj1025sbc-bzip2-1.0.6.0.1             	  79.0K
/nix/store/62ar9xmrlcnlgmwgfi77xz6bq1180vhi-zlib-1.2.11                 	 129.5K
/nix/store/63jwkphcgl7yzcx168yns0540f2c4msm-keyutils-1.6-lib            	  41.0K
/nix/store/6qggmn4di5rhylh9jlah6rbcz6vwhb2x-libevent-2.1.11             	 875.8K
/nix/store/6yaj6n8l925xxfbcd65gzqx3dz7idrnn-glibc-2.27                  	  26.8M
/nix/store/8c6pfvb836qv6maqlm47a9hjmmsm4rvc-gnupg-2.2.17                	  10.5M
/nix/store/8kaqqz7x3fgyy84wn2zpbpkmdzvrm6x6-p11-kit-0.23.16.1           	   3.5M
/nix/store/8wr3wcj9qldb2ak8ccxvyf4dm9zzh7cx-libseccomp-2.4.1-lib        	 298.6K
/nix/store/8z9l1kblrzakvm64i6dpwmdkh8irfash-systemd-243                 	  23.1M
/nix/store/a66s8hzy6w34dlh6ahgfdwaiglpcny65-gnutar-1.32                 	   2.7M
/nix/store/agc9nn5r0jm399lsfm0rx3m1gv40frsr-libunistring-0.9.10         	   1.6M
/nix/store/b6fp8g085zyhq02vivdzdirb4mgp5ggi-openssl-1.1.1d              	   4.0M
/nix/store/bswbcw4y9mr4ngj6r7gsv3drqlcnpldf-libkrb5-1.17                	   2.3M
/nix/store/d9mj4lwxcibgdm5aaa66r8i9svnb6bpm-linux-pam-1.3.1             	   1.9M
/nix/store/g0d5ykr6jxbl4h7rhsz3mi5hp7gz4p2y-kbd-2.0.4                   	   2.5M
/nix/store/g6hcw252yn4shagc7wg40biy3hmmpn09-libmnl-1.0.4                	  42.7K
/nix/store/gasyimps4d9lwl1pc44mhzgjb20dm7i6-libnetfilter_conntrack-1.0.7	 200.4K
/nix/store/hljwhpqjhpy5327zfmzjjh8xyly3hiy2-glibc-2.27-bin              	   2.6M
/nix/store/i945gbylyzlz5gcdsj81vfbaz9yji37w-lz4-1.9.1                   	 485.0K
/nix/store/isg5d6rh4zdva16hxs7qg6k1s96v39mx-sqlite-3.28.0               	   1.2M
/nix/store/j2p1qjbajqfb95ba3dqgjbsknipknikk-gmp-6.1.2                   	 682.4K
/nix/store/ji9yrngymyigsqzcqaavng7v4dws32q7-nghttp2-1.39.2-lib          	 188.6K
/nix/store/jssgml4p8vzs7ic5cqy7hh48m57swdb9-dns-root-data-2019-01-11    	   4.4K
/nix/store/jsx6f89kxy4apq8w9y434rf5mjlsawzi-nettle-3.4.1                	 501.1K
/nix/store/kglyaag9larw9hc1pc7iybzj1yzyy5x2-libassuan-2.5.3             	  98.1K
/nix/store/kn9w6k46qmzrv3hgzs1csrrs3dcad7h6-attr-2.4.48                 	  87.0K
/nix/store/kx56d14p0qm2awn0qrqrv4rb8xdhvhpi-coreutils-8.31              	   1.7M
/nix/store/l6h4ya0wzb4b8mr0y58k2gh2nhfql4sn-bash-4.4-p23                	   1.3M
/nix/store/lng218nwk66q5l3c3pq4826ggj4rvyfr-libmicrohttpd-0.9.66        	 163.8K
/nix/store/m52arbrnwm1km3yagr9iamsp2sqbmmip-libssh2-1.9.0               	 283.7K
/nix/store/mig9a44n4swlhwyamy8hhghnh4ifxk4j-unbound-1.9.3-lib           	 881.8K
/nix/store/mvs0vqiqp6186wpgs7z18agw0gs6l6ji-pcre2-10.33                 	   1.6M
/nix/store/najvrr9mppdrgjh529l79w8px36wn58z-gcc-8.3.0-lib               	   5.5M
/nix/store/pdpgm7h0mcbc9xidn0x1xyzcbqdzn2ad-libgcrypt-1.8.5             	   1.2M
/nix/store/pk6h6pzmwaclxb9rpzvh5rk346mq8nyl-iptables-1.8.3              	   2.8M
/nix/store/q8796x08wb1cmzqg5b6mx6k1k0kcxp8i-libgpg-error-1.36           	 701.2K
/nix/store/q9vxib6xc66i3w9pqyddbdlhqc4rshc3-kexec-tools-2.0.20          	 237.7K
/nix/store/qira6x24xinnzg3ksgz1znj0k0i04v6i-gnutls-3.6.9                	   2.7M
/nix/store/r4i08s94s97jiwx5pwnw2qzgdwi404vn-libapparmor-2.13.1          	 435.2K
/nix/store/r5s3w32ahjzdlzsfrhybc3l2qcpi6yb2-libpcap-1.9.0               	1004.8K
/nix/store/sgganmpm2bbnqmgz35hrgp4d0cvml6ir-gzip-1.10                   	 146.6K
/nix/store/x0yc4mysvi3p0k46wiipd4v7n6g4kwb4-libnfnetlink-1.0.1          	  56.1K
/nix/store/xbs1byln52wik4ilkg2ah8mlx1jw12s9-systemd-243-lib             	   1.6M
/nix/store/xnhkyg25aw87ivf7adbnfivfg779a5aw-util-linux-2.33.2-bin       	   5.4M
/nix/store/yk8lp0x7sml42gaf9gfkr6cwx99glz7b-xz-5.2.4                    	 333.1K
/nix/store/ynyacrpj8876kqv7xmbhak1w2gmp4rk4-curl-7.65.3                 	 626.5K
/nix/store/z0bpm56favz7yzas3j9023lqisbr4q5s-kmod-26                     	 321.6K
/nix/store/z39757pg1gp5lgkxcn0yv6nv4lgmpnad-libffi-3.2.1                	  50.2K
/nix/store/z7y1hqcw0h6x5pm9piilxpv68v0s6n31-shadow-4.6                  	   3.6M
/nix/store/zrd8dbxrq8shpfy2xh68l02qqyd4vy97-db-4.8.30                   	   3.3M
```
Here is a diff between the systemd actually running in my systemd and the one in my branch:
```
$ diff systemd-normal systemd-importd
8a9
> curl-7.65.3                 	 626.5K
14a16,17
> gnupg-2.2.17                	  10.5M
> gnutar-1.32                 	   2.7M
19a23
> keyutils-1.6-lib            	  41.0K
21a26
> libassuan-2.5.3             	  98.1K
27a33,34
> libkrb5-1.17                	   2.3M
> libksba-1.3.5               	 256.3K
34a42
> libssh2-1.9.0               	 283.7K
39a48,50
> nghttp2-1.39.2-lib          	 188.6K
> npth-1.6                    	  48.6K
> openssl-1.1.1d              	   4.0M
43c54,55
< systemd-243                 	  22.8M
---
> sqlite-3.28.0               	   1.2M
> systemd-243                 	  23.1M
45c57
< unbound-1.9.4-lib           	 881.8K
---
> unbound-1.9.3-lib           	 881.8K
```
As `gpg` is only used to verify signatures, I can look into making the `gpg` expression used even more minimal, ~maybe I can get rid of `openldap` too~ __done__. Would that make you less opposed to this pr?

> isn't the gnupg build here build without guiSupport, so the x11 dependency would go away?

Yes!

> also, can't we hide this feature behind an enable flag in the systemd derivation and people could enable it via an option?

That might be something to do in the future, but I see two problems here:
+ the current `systemd` ships a broken component. It ain't clever IMHO to ship something partially broken by default, and give an opt-in to fix it.
+ also it might cause some headache to have two `systemd` packages. If it is a switch in the expression, people who alter it will have two different versions of `systemd` at all time, since many packages depend on the `systemd` with the switch set to false. On the other hand, if the switch is global there will be two versions of all packages which depend on `systemd`.

Edit:
1. I reduced the `gpg` deps even further. Changed that above.
2. The size of `systemd` itself changes from `22.8M` to `23.1M`.
