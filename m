From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Sat, 18 Apr 2020 15:16:53 +0000
Message-ID: <83888.r395918631@nixpkgs.nixlore.dev>
In-Reply-To: <83888@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#pullrequestreview-395918631
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to have broken `pandas` on master:
https://hydra.nixos.org/build/116790996/nixlog/1

Once that issue is fixed, is this the expected overlay syntax to slice in MKL across the stack?

```nix
self: super: {
  blas = super.blas.override { blasProvider = self.mkl; };
  lapack = super.lapack.override { lapackProvider = self.mkl; };
}
```

When I build `numpy` with this, it does depend on `mkl`, but it fails to propagate properly in `site.cfg`, resulting in broken packages:

```console
$ nix path-info -r $(nix-build -A pythonPackages.numpy)
/nix/store/0i4wbhkj6663nlh63ydhr01vx8w90s49-ncurses-6.2
/nix/store/54ck0amp142w7n107139nabba265b910-db-5.3.28
/nix/store/66bmzz2vhnrqwbgpp7mki4dbvqgyjhz3-bzip2-1.0.6.0.1
/nix/store/9wpidgg9kmk9kbdk0hivvl7ibwxf4p7v-acl-2.2.53
/nix/store/an6bdv4phxsz14q2sk57iscl2dc7bnj1-glibc-2.30
/nix/store/d107q6qzjb8a7zxng5ipnmhzhjsa63v4-sqlite-3.31.1
/nix/store/d14pjxdkw2nrxa67psip33gg07qlmpym-python2.7-numpy-1.16.5
/nix/store/ffli6m23501dkiznwlkf6n4xvrj02snr-bash-4.4-p23
/nix/store/fs0h13zxb5hcv1vr6yf2ijzp943jb6hy-coreutils-8.31
/nix/store/g39cbah5km1rm4x0b884z2zr6ihy1p4b-openssl-1.1.1d
/nix/store/jy89v2q2zv074mvw91jgqcvkmk7yqx69-gcc-9.3.0-lib
/nix/store/kj4wcnwb1aqwsjwmr9y87vcxnfw6hz8b-blas-3
/nix/store/mdnyphb6385xrcx2qw2g43bq81x1p67m-python-2.7.17
/nix/store/ng9zankqfy28adyymk428kkq7d5vwxh7-attr-2.4.48
/nix/store/rxdznqyyg77h3653i4f8ch7frb71p24d-libidn2-2.3.0
/nix/store/vqw8gcny555rkivz01na43k4k9yv511z-gdbm-1.18.1
/nix/store/yzlphm7d4y2p3gn4shx2c9zg354jvp7k-libunistring-0.9.10
/nix/store/zijyx49rya9hy1y273dffhnhgvhsfym8-readline-6.3p08
/nix/store/zsr1dksfh97yvb49k3rni00q5lppd9pd-zlib-1.2.11
/nix/store/zvhc408syj86cdv6bmcgrmh849116xvv-lapack-3
```
(Note no `mkl` in closure)
