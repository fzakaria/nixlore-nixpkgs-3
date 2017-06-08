From: "lzhang10" <lzhang10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fail to build python2.7-pycairo
Date: Thu, 08 Jun 2017 19:28:05 +0000
Message-ID: <26475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26475
X-GitHub-Login: lzhang10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The URL to file `pycairo-1.10.0-waf_python_3_4-1.patch` is broken and can not be downloaded during build:
```
trying http://www.linuxfromscratch.org/patches/blfs/svn/pycairo-1.10.0-waf_python_3_4-1.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download pycairo-1.10.0-waf_python_3_4-1.patch from any mirror
...
cannot build derivation .../nix/store/f9ll92sns2d4y2njcvsfxb69hjcccimc-python2.7-pycairo-1.10.0.drv: 1 dependencies couldn't be built
```


### Steps to reproduce
- install latest nix on SL6
- update unstable channel
- run `nix-env -i xpra`


## Technical details

* System: (SL6)
* Nix version: nix-env (Nix) 1.11.9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26475
