From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idrisPackages: add packages
Date: Tue, 20 Mar 2018 00:16:38 +0000
Message-ID: <37358.c374429249@nixpkgs.nixlore.dev>
In-Reply-To: <37358@nixpkgs.nixlore.dev>
References: <37358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37358#issuecomment-374429249
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cube and vecspace have invalid checksums:

```
  /nix/store/w6rcrjsmrf3sgxyqr8zga81vpjxz1kdx-source.drv
  /nix/store/412andibjji60659yqn1ng0zryfkrxa9-cube-2017-07-05.drv
  /nix/store/kjyppbik1cx9d5ni2w82m9kaymxvqha4-source.drv
  /nix/store/g8r70wyyy79d99b8hg4i55dn093ygg75-vecspace-2018-01-12.drv
building '/nix/store/kjyppbik1cx9d5ni2w82m9kaymxvqha4-source.drv'...
building '/nix/store/w6rcrjsmrf3sgxyqr8zga81vpjxz1kdx-source.drv'...
trying https://github.com/clayrat/idris-vecspace/archive/6830fa13232f25e9874b3f857b79508b5f82cb99.tar.gz
trying https://github.com/aatxe/cube.idr/archive/f8bfa35a68a09b4685e8152901609de8ee115d73.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   164    0   164    0     0    373      0 --:--:-- --:--:-- --:--:--   373
100   156    0   156    0     0    340      0 --:--:-- --:--:-- --:--:--   340
100  2094  100  2094    0     0   2331      0 --:--:-- --:--:-- --:--:--  6820
unpacking source archive /build/6830fa13232f25e9874b3f857b79508b5f82cb99.tar.gz
100 12264  100 12264    0     0  12264      0  0:00:01  0:00:01 --:--:-- 25496
unpacking source archive /build/f8bfa35a68a09b4685e8152901609de8ee115d73.tar.gz
fixed-output derivation produced path '/nix/store/haf59jyrgzfdrl5a9m5k63ijna11njfi-source' with sha256 hash '1dwz69cmzblyh7lnyqq2gp0a042z7h02sh5q5wf4xb500vizwkq2' instead of the expected hash '1yanvzijnkzscf5f2fx4zh4kkc6i0pmasdyg49smqp32da219lqc'
cannot build derivation '/nix/store/g8r70wyyy79d99b8hg4i55dn093ygg75-vecspace-2018-01-12.drv': 1 dependencies couldn't be built
fixed-output derivation produced path '/nix/store/cadfjvrj2mmq99a2fppyfq59wq287389-source' with sha256 hash '0p0k3hqhscck6xjz6n58blhr4qxmdjw7x044l41b9mdr8m77wv46' instead of the expected hash '11k45j0b4qabj6zhwjvynyj56nmssf7d4fnkv66bd2w1pxnshzxg'
cannot build derivation '/nix/store/412andibjji60659yqn1ng0zryfkrxa9-cube-2017-07-05.drv': 1 dependencies couldn't be built
error: build of '/nix/store/412andibjji60659yqn1ng0zryfkrxa9-cube-2017-07-05.drv', '/nix/store/g8r70wyyy79d99b8hg4i55dn093ygg75-vecspace-2018-01-12.drv' failed
```
