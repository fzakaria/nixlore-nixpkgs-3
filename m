From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dep2nix: init at 0.0.1
Date: Fri, 01 Jun 2018 19:36:25 +0000
Message-ID: <41352.c393987660@nixpkgs.nixlore.dev>
In-Reply-To: <41352@nixpkgs.nixlore.dev>
References: <41352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41352#issuecomment-393987660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41352&attempt_id=18a5f3b1-0469-4d59-b93e-bc57f83806c7)

Attempted: dep2nix

Partial log (click to expand)
```
    + set -o pipefail
    ++ nix eval '(builtins.anotherNull)' --option setting-set true --option plugin-files /private/tmp/nix-build-nix-2.0.4.drv-0/nix-2.0.4/tests/plugins/libplugintest.dylib
    error: opening lock file '/private/tmp/nix-test/var/nix/db/big-lock': Permission denied
    + res=
48 out of 51 tests failed
make: *** [mk/tests.mk:12: installcheck] Error 1
builder for '/nix/store/hbv0sai8kdsv4rc009jd3jypzqpblyap-nix-2.0.4.drv' failed with exit code 2
cannot build derivation '/nix/store/y89wiz0ykdp6hcvg7b0ppp04cbwh93ls-nix-prefetch-git.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/72np7kwgv2yganm97ccb1ac6nsam3jb5-dep2nix-0.0.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/72np7kwgv2yganm97ccb1ac6nsam3jb5-dep2nix-0.0.1.drv' failed
```
