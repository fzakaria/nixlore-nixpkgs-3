From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Provide GIT_SSL_CAINFO if missing
Date: Mon, 17 Nov 2014 08:13:45 +0000
Message-ID: <4440.c63271765@nixpkgs.nixlore.dev>
In-Reply-To: <4440@nixpkgs.nixlore.dev>
References: <4440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4440#issuecomment-63271765
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference is that this patch doesn't wrap git but the subcommands that
need it...

On Mon, Nov 17, 2014, 09:12 Peter Simons notifications@github.com wrote:

> We've had a wrapper before and it _did_ break git-annex (and possibly
> other tools). See 1849840
> https://github.com/NixOS/nixpkgs/commit/1849840aa3d967ea9b943d79a7b56860570fd28a
> (reverted in 78e5e55
> https://github.com/NixOS/nixpkgs/commit/78e5e556ccea2ba6bb0a421b8a770b6296eb6915)
> and 88b5578
> https://github.com/NixOS/nixpkgs/commit/88b5578a579ca7eefc8ac5507f9a5be3cc3684ca
> (reverted in 9208252
> https://github.com/NixOS/nixpkgs/commit/92082524a96f74f356fe821608ed48ef04f9bc2d).
> This has been tried before ...
> 
> I am pretty sure it's possible to wrap git in a way that plays nicely with
> its internal assumptions, but just calling wrapProgram doesn't do the
> trick.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4440#issuecomment-63271641.
