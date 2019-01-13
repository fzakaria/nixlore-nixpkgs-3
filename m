From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: release-18.03 cherry-pick broke Linux kernel build
Date: Sun, 13 Jan 2019 19:35:30 +0000
Message-ID: <53891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53891
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Commit `9caa69fbae07cbf981be2d4cec507a102b408444` was cherry-picked on `release-18.03`, upgrading Linux to `4.14.90`.

This broke the Linux kernel build ([build log](https://hydra.nixos.org/build/86163783/nixlog/1/tail)):

```
error: unused option: CIFS_POSIX
```

Correspondingly Hydra at https://hydra.nixos.org/eval/1496909#tabs-now-fail has 656 newly failing jobs.

`4.14.89` does not have the issue, but all newer kernels do, e.g. the current `4.14.93`.

## Likely reason

From https://lkml.org/lkml/2018/12/21/445:

```
      cifs: In Kconfig CONFIG_CIFS_POSIX needs depends on legacy (insecure cifs)
```

* https://patchwork.kernel.org/patch/10666777/
* https://github.com/torvalds/linux/commit/6e785302dad32228819d8066e5376acd15d0e6ba

I suspect the fix in newer `nixpkgs` branches is commit 98ac5710bd493b36635bc1f9c2924bb66605e6f5.

Don't know yet what the corresponding transformation on `CIFS_POSIX y` in is.

## Approach

We should immediately either fix this using the same transformation as in commit 98ac5710bd493b36635bc1f9c2924bb66605e6f5 or revert the `.90` upgrade, so that people still using `18.03` don't suffer from this.

(It is officially EOL but the fact that there was a kernel backport shows that some still care / are migrating.)

CC @NeQuissimus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53891
