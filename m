From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rPackages.MASS: download error
Date: Mon, 23 Nov 2015 16:18:52 +0000
Message-ID: <11230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11230
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-env -i R
```

fails on Ubuntu Linux 14.04.2.

with messages about MASS like:

```
trying http://brieger.esalq.usp.br/CRAN/src/contrib/MASS_7.3-44.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
```

and in other cases with messages related to invalid sha256 hashes.

```
output path ‘/nix/store/1r6cy4qagvd5b87nzcn3g92nskp5flrd-MASS_7.3-44.tar.gz’ should have sha256 hash ‘16z7z1afavfhis5jp4v7ybgy7arj8ivpggxqhkx449r28wjy4pw3’, instead has ‘102rw6gw1mrbr00s8b1bnz2yh2nqk411qdhs6kncs6scalixjb5p’
building path(s) ‘/nix/store/r92jcf1p0xj407l7r5zgsgcywjxhyxl0-Matrix_1.2-2.tar.gz’
cannot build derivation ‘/nix/store/gzcmrc9bd22j59111x0marpg0mydmgg7-r-MASS-7.3-44.drv’: 1 dependencies couldn't be built
killing process 26600
cannot build derivation ‘/nix/store/ayh5d25xcvgw24lpm0la4vixwsjx1ic2-R-3.2.2-wrapper.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/ayh5d25xcvgw24lpm0la4vixwsjx1ic2-R-3.2.2-wrapper.drv’ failed
```

Is R meant to be broken or known to be broken? IIRC, it has been this like at least 6 months.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11230
