From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: init at rc2
Date: Wed, 12 Feb 2020 09:55:51 +0000
Message-ID: <78482.c585124548@nixpkgs.nixlore.dev>
In-Reply-To: <78482@nixpkgs.nixlore.dev>
References: <78482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78482#issuecomment-585124548
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also looked at the tasks you mentioned:
>     * [ ]  go through the logs and look for suspicious warnings
>       - filed: https://bugs.llvm.org/show_bug.cgi?id=44726 (bootstrap w/ `gcc`)
>       - filed: https://bugs.llvm.org/show_bug.cgi?id=44727 (bootstrap w/ `gcc`)
>       - filed: https://bugs.llvm.org/show_bug.cgi?id=44808 (harmless warning)
I also have these warnings using gcc 9.2.
>     * [ ]  `llvm` being built twice for `llvmPackages_10` ?
As far as I can see looking at the drv-files this is the result of building a version with Poll and one without.
> 
> Reaching out to @dtzWill for pointers.
> 
> Miscellaneous:
> 
>     * needs to be changed to target the `staging` branch?
>     * check which patches are still necessary (and why)
I had a look at all the patches and I think we still need all the remaining ones (the changes are not in the upstream code). 
>     * fix up the hashes
>     * optionally: add `libcompression` as a dependency?
libcompression seems to be an unfree apple library, from [pkgs/development/tools/xcbuild/default.nix ](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/xcbuild/default.nix)
>     # Apple Open Sourced LZFSE, but not libcompression, and it isn't
>     # part of an impure framework we can add
