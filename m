From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex missing depend on a specific version of git
Date: Mon, 10 Feb 2014 18:11:07 +0000
Message-ID: <1725.c34662431@nixpkgs.nixlore.dev>
In-Reply-To: <1725@nixpkgs.nixlore.dev>
References: <1725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1725#issuecomment-34662431
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does git-annex use git? Nix provides absolute paths to the
store-entries of the buildInputs (in this case git) at build-time. If you
don't depend on PATH, everything should be fine.

On Mon, Feb 10, 2014 at 6:47 PM, Joey Hess notifications@github.com wrote:

> I noticed that git-annex can be installed without installing git. I assume
> this means any version of git could be installed with it.
> 
> However, at build time, git-annex checks the git version, and it builds
> this version into the binary as an optimization. Occasionally it will use
> new features provided by the version of git it was built against. (You can
> find these by grepping the source for Git.BuildVersion.older.)
> 
> I don't know if I understand how run-time dependencies between nix
> packages work, but from my Debian POV, git-annex needs to depend on git >=
> $build_version.
> 
> (There's also no way to use git-annex to do anything useful until git is
> installed, so I feel it's a bug that it doesn't pull in git -- although
> again I don't know that I understand nix's approach to dependencies.)
> 
> Thanks for packaging my software in nixos!
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/1725
> .
