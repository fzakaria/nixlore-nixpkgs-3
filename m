From: "ariutta" <ariutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Never put `buildInputs` and `propagatedBuildInputs` on the PATH
Date: Fri, 22 Jun 2018 19:09:47 +0000
Message-ID: <28325.c399550787@nixpkgs.nixlore.dev>
In-Reply-To: <28325@nixpkgs.nixlore.dev>
References: <28325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28325#issuecomment-399550787
X-GitHub-Login: ariutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This goal is definitely desirable. But how do we express a dependency of `PackageA` on `PackageB` where `PackageA` calls `PackageB` from the command line? For example, @svanderburg's `composer2nix` depends on `nix-prefetch-scripts`, because it [calls `nix-prefetch-url`](https://github.com/svanderburg/composer2nix/blob/2f130084b545992954567d758039bf65698e1603/src/Composer2Nix/Sources/ZipSource.php#L43) via `shell_exec `.

Can we always patch `PackageA` so it calls `PackageB` using the full path to the `PackageB` executable?

Do we need the concept of "peer dependencies"? (I hope not!)

I ran into this in issue https://github.com/NixOS/nixpkgs/issues/41613, but I was able to work around it by [modifying the "internal" `PATH`](https://github.com/NixOS/nixpkgs/issues/41613#issuecomment-396523731) used by Vim.
