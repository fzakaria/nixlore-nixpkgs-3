From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PSA: systemd in initramfs
Date: Mon, 04 Nov 2019 20:21:53 +0000
Message-ID: <72401.c549530178@nixpkgs.nixlore.dev>
In-Reply-To: <72401@nixpkgs.nixlore.dev>
References: <72401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72401#issuecomment-549530178
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current closure:

```
36K     /nix/store/17xr28nkr5ag10w386pxykvxy9kfq8wl-libcap-2.27-lib
84K     /nix/store/dhvf0bhjynghdpay0b6lpds1msxal4z8-bzip2-1.0.6.0.1-bin
92K     /nix/store/xvjxwc2hqddhk6g33m96dv66z7ch2mad-bzip2-1.0.6.0.1
152K    /nix/store/m1qb538b5ic2j822zyjyj5h3i04lyca0-zlib-1.2.11
180K    /nix/store/ryq3kb1a508yxy9z4jpqj5n55l78jplz-gzip-1.10
404K    /nix/store/4raxvk6vj57q9h5z4zzvq9ildayvrp1n-kmod-26
412K    /nix/store/j02gkp91nnjlbp6j58lgaj5gx41f4cci-xz-5.2.4
1004K   /nix/store/y0czvd9pkrng1b45fd4hl4qqpy9yb0ka-busybox-1.30.1
1.4M    /nix/store/zavn4np1jvm79f0rafkv0p1mrag09qkz-bash-4.4-p23
1.7M    /nix/store/cybq1magn5ij8r9nvcb6sqy3i7lpgwcs-util-linux-2.33.2
1.8M    /nix/store/hmm0k2pqs5fkff3p6gzraigxg0g3xlkm-systemd-243-lib
1.8M    /nix/store/vnxng3k0f7wrs297x9hxh9csvbinh1qf-coreutils-8.31
2.6M    /nix/store/9ixhrn06mq3hxsqq9hwvv2kjah4fzx99-glibc-2.27-bin
4.2M    /nix/store/b1i93xpjmajq42azv5jzpmkhqbgh7mkn-shadow-4.7
4.2M    /nix/store/x8ahicv59dnlybiasb7676hcvz63fmz7-kbd-2.0.4
5.4M    /nix/store/bgr5kldcqanf7bhgh6n42mr5b4vv6cxs-util-linux-2.33.2-bin
11M     /nix/store/wbwy0z8vmrl7ysfh4wjx4aaq9p0ld7x9-systemd-243
29M     /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27
65M     total
```

I think it’s good enough for now, I am a little tired of optimising this one to be honest. If someone want to help, you are welcome.

* The obvious next step is to get rid of Bash and replace it with `ash` from busybox. It appears there because the `/bin/bash` is being substituted with it in shebangs and error messages (!) in a bunch of packages. I haven’t looked yet into possible options here.
* Would be nice to shrink `util-linux` further (here it is already `utillinuxMinimal`), I think they only need `(u)mount`, `libmount`, and `libblkid` from it (while the fattest things in there are fdisk), but I am not sure.
* `kbd` is a candidate for a surgery that will remove all keymaps but qwerty, because who needs them in initramfs anyway.
* `coreutils` has to be replaced with `busybox`. At the moment it doesn’t work because their `ln` does not support `--relative`, but there are systemd patches on the internet for this.

Regarding glibc vs. musl, there are two possible approaches (and both of them have already been implemented by people on the internet):

1. Patch musl to make it more compatible with glibc ([1]).
2. Patch systemd to make it compatible with musl ([2]).

IIUC, systemd developers have been hostile to the idea of supporting other libc’s, but, on the other hand, I’m pretty sure I saw some musl-related patches being applied on the mailing list.

musl developers are also not huge fans of improving glibc compatibility. Their position is that they want to be compliant with the standards, so they will merge anything only if it does not contradict the standards (yes, apparently, there are things in glibc that are no in line with POSIX, but do not quote me on this), and if it looks like it might become the standard soon. So, as one could imagine, getting something merge into libc is tricky as well.

I am not sure what move would be right here, as I have both sides have valid arguments. I think the best approach would be a mix of the two: contribute to systemd changes that revert it to officially standardised APIs, where it makes sense; contribute to musl where it does not contradict existing standards; provide a compatibility layer in all other cases. Maybe, I’ll get back to it one day, but for now I am not entirely convinces that it is a good idea.

[1]: https://github.com/matijaskala/musl-patches
[2]: https://github.com/kraj/meta-musl/tree/master/recipes-core/systemd/systemd
