From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python packages installing absolute paths to $out/lib/python-xxx/site-packages
Date: Fri, 03 Mar 2017 11:27:37 +0000
Message-ID: <23438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23438
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's some python packages in nixpkgs that fail due to the use of the `wheel` python build system. Here's one case that I manually fixed: https://github.com/aquynh/capstone/pull/783.

The reason for this seems to be that with wheels, paths in in `data_files` in the `setup.py` are *always* interpreted relative to the `SITE_PACKAGES` directory, *even if they start with a `/`*.  Some packages, however, try to manually construct an absolute path, which is how we end up with double absolute paths.

Here's a list of affected packages (`nix-locate 'site-packages/nix/store'`):

- [x] `yc9vgl2bjvd42qlxpydwwk56819qjk59-electrum-dash-2.4.1/lib/python2.7/site-packages/nix` /cc @np 
- [x] `kslpi5ih76qqy6ciiam5r1aa4xjgnml4-getmail-4.53.0/lib/python2.7/site-packages/nix` /cc @domenkozar @7c6f434c
- [x] `r9myky0b01yjhk6fl1yfxpwcz8i38ila-xpra-0.17.6/lib/python2.7/site-packages/nix` /cc @offlinehacker 
- [x] `fr598z84y99c0rfxvlakj50rldvjmxqc-python3.5-qnotero-1.0.0/lib/python3.5/site-packages/nix`/cc @nico202 
- [ ] `idyrkzskcm0wsrr54q51c05r0dk5wkbl-cloud-init-0.7.9/lib/python2.7/site-packages/nix` /cc @madjar 
- [x] `kmgrq1a2rhdd0mww18mhqlrfaz72xqni-rubber-1.4/lib/python2.7/site-packages/nix` /cc @ttuegel @peterhoeg 
- [ ] `bpr1321mk0v53k06fj8cby4pzmqlky6n-knockknock-rbf14bbff/lib/python2.7/site-packages/nix` @copumpkin
- [ ] `v8r2cw2jp19v3gl9lxk3q6i3h7f8i86q-pithos-1.1.2/lib/python3.5/site-packages/nix` /cc @obadz @jgeerds 
- [ ] `rvhnn46nxf6v57ins74qfvvnddpxv4wr-ulauncher-4.4.0.r1/lib/python2.7/site-packages/nix` @aaronjanse @worldofpeace
- [ ] `zm1fflgbmw3d6g7xr4i3ab8xgvm93qmb-setools-2017-11-10/lib/python3.7/site-packages/nix` (no maintainer listed)
- [ ] `4f0qs8089zc3wnx1nd58w4lrd74d5pba-pypolicyd-spf-2.0.2/lib/python3.7/site-packages/nix` @abbradar
- [ ] `qv7ixwb3slpcba2lc9fbvnkw77lg6ffy-nicotine-plus-1.4.1/lib/python2.7/site-packages/nix` @klntsky
- [ ] `la2nk7cjmkmrz3q4h67flb8089jd2ns1-nagstamon-3.2.1/lib/python3.7/site-packages/nix` @pSub
- [ ] `iizf6hlz6r1sxbsc980xw9y39sif5vwa-gshogi-0.5.1/lib/python3.7/site-packages/nix` @ciil
- [ ] `6a8vpv1g9xmxch20wqq56chhlgy0v84v-electrum-ltc-3.1.3.1/lib/python3.7/site-packages/nix` @asymmetric

I haven't checked it this is a problem for the function of the packages (it could still be harmless). Perhaps we should fix these before the release, like #23253? (/cc @globin)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23438
