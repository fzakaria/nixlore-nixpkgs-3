From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex missing depend on a specific version of git
Date: Mon, 10 Feb 2014 18:48:54 +0000
Message-ID: <1725.c34666477@nixpkgs.nixlore.dev>
In-Reply-To: <1725@nixpkgs.nixlore.dev>
References: <1725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1725#issuecomment-34666477
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, in this case the (in my opinion) nicest option is running
wrapApplication on git-annex. This will generate a wrapper which makes sure
that the correct git is in PATH for git-annex.

On Mon, Feb 10, 2014 at 7:44 PM, Joey Hess notifications@github.com wrote:

> git-annex uses git by running it from PATH.
> 
> I installed nixos today, and after nix-env -i git-annex, git was not
> installed. This means that for example "git-annex test" fails.
> 
> ## 
> 
> see shy jo
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/1725#issuecomment-34665973
> .
