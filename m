From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: respect the `name` argument
Date: Thu, 22 Oct 2015 16:48:52 +0000
Message-ID: <10539.c150286393@nixpkgs.nixlore.dev>
In-Reply-To: <10539@nixpkgs.nixlore.dev>
References: <10539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10539#issuecomment-150286393
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apart from the missing 'rec' to bring 'name' into scope (see travis-ci), I think this actually causes a regression :-(

For example, try adding a character to the attic fetchurl name argument (to force rebuild). Then observe:

```
$ nix-build -A attic.src
these derivations will be built:
  /nix/store/3p3bn08hw55zizkibpx7y9sdxwrfbymv-attic-0.16-src2.drv
building path(s) ‘/nix/store/nig234fc7nf1lz0i2bnk8rnzfqbjabm5-attic-0.16-src2’

trying https://github.com/jborg/attic/archive/0.16.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   117    0   117    0     0    190      0 --:--:-- --:--:-- --:--:--   208
100 87985    0 87985    0     0  51791      0 --:--:--  0:00:01 --:--:--  111k
unpacking source archive /tmp/nix-build-attic-0.16-src2.drv-0/attic-0.16-src2
do not know how to unpack source archive /tmp/nix-build-attic-0.16-src2.drv-0/attic-0.16-src2
```
