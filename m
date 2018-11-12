From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rambox: 0.6.1 -> 0.6.2
Date: Mon, 12 Nov 2018 10:48:43 +0000
Message-ID: <50262.r173842544@nixpkgs.nixlore.dev>
In-Reply-To: <50262@nixpkgs.nixlore.dev>
References: <50262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50262#pullrequestreview-173842544
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

0.6.1 builds for me locally just fine. This, however, does not:

```
❯ nix-build . -A rambox
these derivations will be built:
  /nix/store/74agph7jnqd9851dmm3kwmpajm0bj3ng-source.drv
  /nix/store/1qzcxmw2dsf8vxlnkiv8w02gs6q793km-node_modules.drv
  /nix/store/7z6halz8c6rz2f2al1cfnggzfd6wxnky-rambox-bare-0.6.2.drv
  /nix/store/l4hnwv9vlxvh81hjkyig2jq4pcnh53q3-Rambox.desktop.drv
  /nix/store/h3wmn6giang6c9ba0n1yc1svlm3jx1bx-rambox-0.6.2.drv
building '/nix/store/74agph7jnqd9851dmm3kwmpajm0bj3ng-source.drv'...

trying https://github.com/saenzramiro/rambox/archive/0.6.2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   133    0   133    0     0    517      0 --:--:-- --:--:-- --:--:--   517
100   134    0   134    0     0    287      0 --:--:-- --:--:-- --:--:--  130k
100 22.7M    0 22.7M    0     0  4527k      0 --:--:--  0:00:05 --:--:-- 6378k
unpacking source archive /build/0.6.2.tar.gz
building '/nix/store/1qzcxmw2dsf8vxlnkiv8w02gs6q793km-node_modules.drv'...
npm WARN using --force I sure hope you know what you are doing.
added 158 packages from 137 contributors and audited 2671 packages in 3.327s
found 4 vulnerabilities (2 low, 2 high)
  run `npm audit fix` to fix them, or `npm audit` for details
fixed-output derivation produced path '/nix/store/l2j3ig4xrs0na6wc4f0ns8rx428zy7gv-node_modules' with sha256 hash '0hbw47653wh159c34f0rlj3p7xy0lvsyp0wh2hl35kv3fnsfbbm0' instead of the expected hash '0mg1ilz65qyxgh5zg1f8fhx7ygz10w8ifamflpwbk8mrvqpkjlvr'
cannot build derivation '/nix/store/7z6halz8c6rz2f2al1cfnggzfd6wxnky-rambox-bare-0.6.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h3wmn6giang6c9ba0n1yc1svlm3jx1bx-rambox-0.6.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/h3wmn6giang6c9ba0n1yc1svlm3jx1bx-rambox-0.6.2.drv' failed
```
