From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre: build failure
Date: Mon, 18 Jul 2016 22:47:08 +0000
Message-ID: <17089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17089
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Calibre doesn't build on latest master. I've bisected the issue down to 766ea7c4ca6dc54bd26a28f67a99257bde2ff331.

cc commit author: @ttuegel.
### Steps to reproduce

nix-build -A calibre
## Technical details
- System: 16.09.git.2b326fa (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09.git.cb53771

```
rasen@Larry ~/nixpkgs> nix-build -A calibre
these derivations will be built:
  /nix/store/1pqzp0m20lbgr839wcb9izrpss5jgkjy-qtxmlpatterns-5.5.1.drv
  /nix/store/rwp8b698cr9j9a0p3cvxsaa5rnw01k27-qtsvg-5.5.1.drv
  /nix/store/c8npg9hmygnf9k9747r2ghmj01nj90yw-qtdeclarative-5.5.1.drv
  /nix/store/350pds3zajnk3hdz4kbqyrjmsv46g5gg-qtsensors-5.5.1.drv
  /nix/store/4kqdyxbs43izp7y5c8vcyza71nx4ljjk-qtmultimedia-5.5.1.drv
  /nix/store/3q5h3jrsidnsisxvj83q07dki3h5ygd2-qtlocation-5.5.1.drv
  /nix/store/rzi1pq3cnqkqb20cq6mc8vgiqmbkl1rg-qtwebkit-5.5.1.drv
  /nix/store/hasim0k54sz4cycbfxggil2xrvkcpbw9-python2.7-PyQt-5.5.1.drv
  /nix/store/viwy2g82mx4wsk0ibz2xg94bl7v71waa-calibre-2.58.0.drv
these paths will be fetched (49.71 MiB download, 49.70 MiB unpacked):
  /nix/store/a3xx7yr3pqvsplw81nknwq3klic41ykn-qtdeclarative-opensource-src-5.5.1.tar.xz
  /nix/store/z252gx7has5d9rhwplawxads156grcyp-qtwebkit-opensource-src-5.5.1.tar.xz
fetching path ‘/nix/store/z252gx7has5d9rhwplawxads156grcyp-qtwebkit-opensource-src-5.5.1.tar.xz’...
building path(s) ‘/nix/store/l0n96fv71dmpmhrg46dqs99k1q0nxv8x-qtsvg-5.5.1’, ‘/nix/store/xyam9i1calr8dbicrd4hvlzzcwcizr8c-qtsvg-5.5.1-dev’
fetching path ‘/nix/store/a3xx7yr3pqvsplw81nknwq3klic41ykn-qtdeclarative-opensource-src-5.5.1.tar.xz’...
building path(s) ‘/nix/store/g142cp12gxrzf623rzg76schjdwbv2yp-qtxmlpatterns-5.5.1’, ‘/nix/store/pvimgjccpc24qx2l5935f2r4312h5f96-qtxmlpatterns-5.5.1-dev’
mkdir: cannot create directory '/nix/store/l0n96fv71dmpmhrg46dqs99k1q0nxv8x-qtsvg-5.5.1/bin': File exists
builder for ‘/nix/store/rwp8b698cr9j9a0p3cvxsaa5rnw01k27-qtsvg-5.5.1.drv’ failed with exit code 1
killing process 18634
killing process 18639
cannot build derivation ‘/nix/store/hasim0k54sz4cycbfxggil2xrvkcpbw9-python2.7-PyQt-5.5.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/viwy2g82mx4wsk0ibz2xg94bl7v71waa-calibre-2.58.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/viwy2g82mx4wsk0ibz2xg94bl7v71waa-calibre-2.58.0.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17089
