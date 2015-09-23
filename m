From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive: mirroring is bad
Date: Wed, 23 Sep 2015 20:47:56 +0000
Message-ID: <10026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10026
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not build `dblatex`(a dependency of `nix`) on nixpkgs master. It can't download some required archives. Changing mirror to `ftp.math.utah.edu` in `pkgs/tools/typesetting/tex/texlive-new/default.nix` also doesn't solve the problem.

It's not a specific dependency, on every run, a different dependency fails(depends on download order).

Steps to reproduce:
- `nix-shell -I ~/nixpkgs -p dblatex` on `nixpkgs/master`

```
trying ftp://tug.ctan.org/pub/tex/historic/systems/texlive/2015/tlnet-final/archive/hyph-utf8.tar.xz

trying ftp://tug.ctan.org/pub/tex/historic/systems/texlive/2015/tlnet-final/archive/gsftopk.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Tim
e     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Tim
e     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Tim
e     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
trying ftp://tug.ctan.org/pub/tex/historic/systems/texlive/2015/tlnet-final/archive/glyphlist.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:03 --:--:--     0curl: (67) Access denied: 530
error: cannot download hyph-utf8.tar.xz from any mirror
builder for ‘/nix/store/w9rz6n1wrixby1mycs6fck0sywj8vz71-hyph-utf8.tar.xz.drv’ failed with exit code 1
building path(s) ‘/nix/store/4l2xs6chhhzsa23g796ypbm2734lv16v-hyphen-base.tar.xz’
cannot build derivation ‘/nix/store/v7hq3p4pqgy2b1g2knhy448l5hwn73sq-texlive-hyph-utf8-687.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/nmnggnvhi43z4mzh3v7m2jd4xa9227y1-texlive-scripts.tar.xz’
building path(s) ‘/nix/store/swaad1cc905fh3l5lb9hid74d7f1hzxc-times.tar.xz’
building path(s) ‘/nix/store/d9pvb1fvdm6l7ax8w3760calnz21f4dp-titlesec.tar.xz’
building path(s) ‘/nix/store/2fmwf45srfqi3bgg6629k7ns0062iq34-tools.tar.xz’
building path(s) ‘/nix/store/2icg1a4x23bs7w5y63rbxbcq09rl7m05-url.tar.xz’
building path(s) ‘/nix/store/wcqf6cdilc55v4bxlwf531f0mnik1r1x-wasysym.tar.xz’
building path(s) ‘/nix/store/22yfj7scwl6a9vvzk5i8k8x83252aiih-zapfding.tar.xz’
cannot build derivation ‘/nix/store/byhr95n2lq68pciq3npiqcf5xma20rfk-texlive-combined-2015.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/byhr95n2lq68pciq3npiqcf5xma20rfk-texlive-combined-2015.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10026
