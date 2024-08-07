From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Wed, 07 Aug 2024 19:26:37 +0000
Message-ID: <6227.c2274195188@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-2274195188
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I'm running into this issue as well while packaging cppyy, with scripts generated during the build assuming that `/usr/bin/env` exists.

> ```nix
> pkgs.runCommand "example" {} ''
>   # Ensure that /usr/bin/env exists in our build sandbox
>   mkdir -m 0755 -p /usr/bin && ln -sfn "${pkgs.coreutils}/bin/env" /usr/bin/env
> ```

This does not work, but the error did not cause the drv build to fail due to the use of `&&`
> mkdir: cannot create directory '/usr': Permission denied

PS: Quoting my reply to the (non-functional?) `usrBinEnv` hook's PR:
> For what it's worth, I ran into a fair few cases of things which expect `/usr/bin/env` to be present during build, which seems fair-enough given that POSIX requires it to be available IIRC.
> 
> `patchShebangs` is a workable solution if the scripts are present in the source tree, though it gets tedious when there are many scripts and it's not obvious whether they are run at build- or run-time; worse, errors won't be apparent until someone cross-compiles the drv and tries to use it.
> 
> However, it gets downright painful when the scripts are generated during the build, and even more error-prone: one must patch whatever is generating the scripts (or somehow run part of the build, then `patchShebangs` then resume the build) and it's even more difficult to ensure the scripts are only used during the build and not shipped in the output.
> 
> All in all, that seems to me like extra tedium for packagers, and a source of subtle cross-compilation bugs.
