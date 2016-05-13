From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TclGPG upstream has moved
Date: Fri, 13 May 2016 10:12:43 +0000
Message-ID: <15429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15429
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Google Code has closed it's doors and so the project has moved to https://chiselapp.com/user/sgolovan/repository/tclgpg/home

Switching the source would be fine but we're missing a `fetchfossil` method and the host doesn't seem to provide `.tar.gz` archives either.

The package is also missing a maintainer.
### Steps to reproduce

```
$ nix-build . -A tclgpg
these derivations will be built:
  /nix/store/apmqk1d81mdaf0m0n13x8hr8lqnw16bq-svn-r74.drv
  /nix/store/hp71pg8k4vg6xad9sy4vkqdi637gp9g5-tclgpg-1.0pre.drv
building path(s) ‘/nix/store/4x0wqasifr5636lc1v9djfb9bymp8ldg-svn-r74’
exporting http://tclgpg.googlecode.com/svn/trunk (r74) into /nix/store/4x0wqasifr5636lc1v9djfb9bymp8ldg-svn-r74
svn: E170013: Unable to connect to a repository at URL 'http://tclgpg.googlecode.com/svn/trunk'
svn: E160013: '/svn/trunk' path not found
builder for ‘/nix/store/apmqk1d81mdaf0m0n13x8hr8lqnw16bq-svn-r74.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/hp71pg8k4vg6xad9sy4vkqdi637gp9g5-tclgpg-1.0pre.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/hp71pg8k4vg6xad9sy4vkqdi637gp9g5-tclgpg-1.0pre.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15429
