From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Babel: Fix use of glibcLocales, skip musl tests
Date: Fri, 27 Dec 2019 17:59:30 +0000
Message-ID: <75676.c569317039@nixpkgs.nixlore.dev>
In-Reply-To: <75676@nixpkgs.nixlore.dev>
References: <75676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75676#issuecomment-569317039
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks like `export LC_ALL="en_US.UTF-8"` is still needed for python27:

@jonringer I've confirmed now that adding any `LC_ALL` does not help if an older version of Nix is used:

Even _before_ this PR, on current `master` (commit 5aae6ee17fe0a7c698441c8bab6daf50b8dc0af4), does the build fail with `NIX_PATH=nixpkgs=. nix-build -A python27Packages.Babel --check` if e.g. Nix 2.0.4 is used.

> ```diff
> -    export LC_ALL="C.UTF-8"
> +    export LC_ALL=C.UTF-8
> ```
>
> The former fails (with the usual error), the latter succeeds.
> 
> Why is that? I thought these should be equivalent in bash.

I have most likely cleared this up as well now: I used remote `--builders` with 2 machines, one of them having Nix 2.3 and the other one Nix 2.0.4 on them. The time the removal of quotes made a difference, it probably happened to pick the 2.0.4 machine
