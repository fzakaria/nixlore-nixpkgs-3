From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: fix build
Date: Thu, 15 Aug 2019 22:19:46 +0000
Message-ID: <66670.r275698356@nixpkgs.nixlore.dev>
In-Reply-To: <66670@nixpkgs.nixlore.dev>
References: <66670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66670#pullrequestreview-275698356
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-review` passes on NixOS
diff LGTM

Not really related to the goal of the PR but, I don't like the implications of the rstudioWrapper for this package. If someone wants to install RStudio (gui), AND use some of the other binaries, they can't without having package conflicts. 
```
$ nix-env -f ./nixpkgs/ -iA rstudio -iA rstudioWrapper
installing 'RStudio-1.2.1335'
installing 'RStudio-1.2.1335-wrapper'
building '/nix/store/fwnv4i16qngwxw75w4qb3d3ggjxpwp4g-user-environment.drv'...
error: packages '/nix/store/v5avxdcq94ar8m5m93x13zjni5xriqqw-RStudio-1.2.1335-wrapper/bin/rstudio' and '/nix/store/0vsrmdk0x8b9q51bqw0imn18mp2v90hd-RStudio-1.2.1335/bin/rstudio' have the same priority 5; use 'nix-env --set-flag priority NUMBER INSTALLED_PKGNAME' to change the priority of one of the conflicting packages (0 being the highest priority)
builder for '/nix/store/fwnv4i16qngwxw75w4qb3d3ggjxpwp4g-user-environment.drv' failed with exit code 1
error: build of '/nix/store/fwnv4i16qngwxw75w4qb3d3ggjxpwp4g-user-environment.drv' failed
```

I feel like the Wrapped version (at the very least) should be re-exporting the binaries, so that you can do either one or the other, but don't need both
