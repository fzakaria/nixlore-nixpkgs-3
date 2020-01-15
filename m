From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seafile-shared: 7.0.2 -> 7.0.5, seafile-client: 6.2.11 -> 7.0.5
Date: Wed, 15 Jan 2020 22:09:02 +0000
Message-ID: <72656.c574879819@nixpkgs.nixlore.dev>
In-Reply-To: <72656@nixpkgs.nixlore.dev>
References: <72656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72656#issuecomment-574879819
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm In the commit @r-ryantm made originally (https://github.com/NixOS/nixpkgs/commit/09fe8e38a2c1fdb79bb90d32f8ccec9f2d774593), the source seems to not have matched the hash:
```
$ nix-build -A seafile-shared.src
these derivations will be built:
  /nix/store/as8pfrxg9h5g2c5ykcpa5dvrx2ncihs9-source.drv
building '/nix/store/as8pfrxg9h5g2c5ykcpa5dvrx2ncihs9-source.drv'...

trying https://github.com/haiwen/seafile/archive/v7.0.3.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   122    0   122    0     0    330      0 --:--:-- --:--:-- --:--:--   329
100  688k    0  688k    0     0   422k      0 --:--:--  0:00:01 --:--:-- 1171k
unpacking source archive /build/v7.0.3.tar.gz
hash mismatch in fixed-output derivation '/nix/store/2zfv8l652avssgj0zw8vs98al5kxjjgv-source':
  wanted: sha256:1lb9ry32xvf1gzzys0ygirny68iydxxrr138jgx28glcqfbb60kb
  got:    sha256:0dpkynidvj613zsa2ry03yxwcp9qjb5ppmvvfjydsav9dl9ryyi4
error: build of '/nix/store/as8pfrxg9h5g2c5ykcpa5dvrx2ncihs9-source.drv' failed
```
