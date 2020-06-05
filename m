From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pillow: 6.2.1 -> 7.1.2
Date: Fri, 05 Jun 2020 21:51:08 +0000
Message-ID: <77714.c639842009@nixpkgs.nixlore.dev>
In-Reply-To: <77714@nixpkgs.nixlore.dev>
References: <77714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77714#issuecomment-639842009
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jonringer
> This is from a few weeks ago, but it seems to mostly still apply.
> Many of these errors indeed seem unrelated to pillow.
> Results from building individual packages
> 
> The only packages I couldn't verify were those depending on tensorflow, specifically pytorch.
> The errors that I found did not seem to relate to pillow, as far as I could tell.
> 
> If somebody can verify the errors I saw with the tensorflow packages, I think that should cover everything after considering the unrelated errors noted for other python packages.
> 
> I'm not sure why these packages would have failed to build in @jonringer's `nixpkgs-review` execution, however.

I'm testing my new 3990X server a built.

Some packages such as `bash-completion` will fail when giving it `NIX_BUILD_CORES=128`, but runs fine when lower.

I think this PR is fine as is. We'll just deal with breakages on master
