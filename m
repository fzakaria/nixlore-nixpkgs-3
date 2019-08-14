From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at-spi2-core: provide fallback dbus_daemon manually
Date: Wed, 14 Aug 2019 18:22:58 +0000
Message-ID: <66634.c521361197@nixpkgs.nixlore.dev>
In-Reply-To: <66634@nixpkgs.nixlore.dev>
References: <66634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66634#issuecomment-521361197
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gets the closure of at-spi2-core from 145M to 58M:

```
36K	/nix/store/z9c50w00y7knb3f13rnrsldb4swvhjvs-libcap-2.27-lib
44K	/nix/store/khw0pddjxljm04k3ssfbx7ii3pyq4vh1-libXdmcp-1.1.3
56K	/nix/store/msrifpln7dxr6sxkbnhjynjsalgvqbjr-libSM-1.2.3
64K	/nix/store/mppjwxsqh2jfzsy06zqwpwra1dcn66f2-libffi-3.2.1
80K	/nix/store/4mj4wmhy664yjxwp57766vcr770jn798-libXau-1.0.9
92K	/nix/store/p9vc77mk6sz7kk0ga7mzk8rzl9avimqf-libXi-1.7.9
108K	/nix/store/ld1awxg8k5aaxndi5i8qcj8ml0yjdb8g-libXext-1.3.4
128K	/nix/store/r6k7lcly1c7ij7xsq16y3dbx5xkw0j9r-libICE-1.0.9
152K	/nix/store/w3wqang215is14xqajycbxmd52b44qkw-zlib-1.2.11
220K	/nix/store/v14crwgs8x6sfmqsfx2ibsqngr9p9pk7-libXtst-1.2.3
408K	/nix/store/ji9kpgmbddkv2l2szzjfqinhja2322k0-xz-5.2.4
468K	/nix/store/b7wk4z5dj5rbwykj0lybymj954jdnmx7-dbus-1.12.16-lib
504K	/nix/store/1y0svafx9vypz073nqnq7qlhssrflqr4-pcre-8.43
556K	/nix/store/dzxjjbjl12zmyl52mb58pb9ji4d1271z-lz4-1.9.1
584K	/nix/store/5n1m1j1mzhzvp14nzialy50mrglnp9bm-libselinux-2.7
932K	/nix/store/dl2syaby2kk608dxj3pfzxpgkv8k02d2-libgpg-error-1.36
1.3M	/nix/store/hmdkg399f3y3x0ffxmy0qqx8hz11sm9k-libgcrypt-1.8.4
1.4M	/nix/store/hd2lb4z71awqyrm8h3mirx1rma9iy85q-at-spi2-core-2.32.1
1.5M	/nix/store/vsh5fm04m6wk1pxdgk9p66sqgnpi7wya-libxcb-1.13.1
1.7M	/nix/store/37rzlcp0v8c9ifmbjix17g5rfk4lrvnp-util-linux-2.33.2
2.0M	/nix/store/f7047cy1jywmw3wfwv57fs7jgqzsclcs-systemd-242-lib
3.5M	/nix/store/fz6s5xxd1c6wgfm9c3g2dz0hnjj1nqn6-libX11-1.6.7
14M	/nix/store/czgfkfnzrgxpk690rrgm7mfwl8gxnnjy-glib-2.60.4
30M	/nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27
58M	total
```

Should fix https://github.com/NixOS/nixpkgs/issues/62421
