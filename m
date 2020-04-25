From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdagent: fixing 90s timeout on shutdown
Date: Sat, 25 Apr 2020 03:51:54 +0000
Message-ID: <85853.c619314827@nixpkgs.nixlore.dev>
In-Reply-To: <85853@nixpkgs.nixlore.dev>
References: <85853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85853#issuecomment-619314827
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to use fetchpatch on the commits which were merged instead of copying the patch in the repo ?

That's not working because:

```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/7grgqj1xvfbjfass17hd1a86z8zyp4qp-spice-vdagent-0.20.0.drv
  /nix/store/24w90iy5lilllhn8k08xw0cmhfsd151w-system-path.drv
  /nix/store/87m9hi02x3l3aiim416za38wdy6yzp60-dbus-1.drv
  /nix/store/nx1kkjdfsr20fif0wi8pb468i997l00w-unit-dbus.service.drv
  /nix/store/0ds4qi3aq7s10d1ql1q46s3q4al2bks6-user-units.drv
  /nix/store/2i3k6305vpd3y2l4k1aijfd6m0sfm49w-system-crontab.drv
  /nix/store/3kb1zagnpgd4vhxsww53yhrijs2qjrj5-unit-systemd-fsck-.service.drv
  /nix/store/4bj9db82flh1swv84xzfdx7ks19c79nf-unit-dbus.service.drv
  /nix/store/5l56mvk87s1kl3spfrb9xkc7nyl5pv0g-unit-spice-vdagentd.service.drv
  /nix/store/7hgyhzlfi11hyv7ydsvzvz8hqiyv5dnc-crontabs.drv
  /nix/store/ris1rabinrq5ynr94724lx70chzfsb11-unit-polkit.service.drv
  /nix/store/nj4aqnypb62rqww9wma4yafh8y805w5y-system-units.drv
  /nix/store/lj79bp2waj12nc0vyg2bkf1zcr000y4r-etc.drv
  /nix/store/5qyqvgzb4gkkzi2kbg9qvgkzz7xa7alj-nixos-system-subi-20.09.git.07320362ff1M.drv
building '/nix/store/7grgqj1xvfbjfass17hd1a86z8zyp4qp-spice-vdagent-0.20.0.drv'...
unpacking sources
unpacking source archive /nix/store/vvdingxmr5g9wyzvqz0q2fwf4pliidfa-spice-vdagent-0.20.0.tar.bz2
source root is spice-vdagent-0.20.0
setting SOURCE_DATE_EPOCH to timestamp 1583846554 of file spice-vdagent-0.20.0/test-driver
patching sources
applying patch /nix/store/cbv4jz23x2cn6yzww3fbhlj2s30a61i6-7b0435ef66af088c1a1be20b6bc6b0fcb76e4e1a.patch
patching file src/vdagentd/vdagentd.c
Hunk #1 succeeded at 1228 (offset 4 lines).
Hunk #2 FAILED at 1233.
1 out of 2 hunks FAILED -- saving rejects to file src/vdagentd/vdagentd.c.rej
builder for '/nix/store/7grgqj1xvfbjfass17hd1a86z8zyp4qp-spice-vdagent-0.20.0.drv' failed with exit code 1
cannot build derivation '/nix/store/24w90iy5lilllhn8k08xw0cmhfsd151w-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5l56mvk87s1kl3spfrb9xkc7nyl5pv0g-unit-spice-vdagentd.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5qyqvgzb4gkkzi2kbg9qvgkzz7xa7alj-nixos-system-subi-20.09.git.07320362ff1M.drv': 1 dependencies couldn't be built
```

So you'd need to patch those patch files also that are aimed at a slightly modified source code...
