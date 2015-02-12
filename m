From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Better documentation for python.buildEnv / virtualenv
Date: Thu, 12 Feb 2015 10:49:52 +0000
Message-ID: <5623.c74051646@nixpkgs.nixlore.dev>
In-Reply-To: <5623@nixpkgs.nixlore.dev>
References: <5623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5623#issuecomment-74051646
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok now wrap that all up in a script that either runs nix-shell or loads
environment variables and you get a nice imperative myEnvFun... Should be a
hit!

On Thu Feb 12 2015 at 11:22:15 AM Benno Fünfstück notifications@github.com
wrote:

> You can create gcroots for each dependency using the following command:
>
> $ nix-shell ... --indirect --add-root <name>
>
> This will create one symlink for each dependency, named <name>-<n>, where
> is a number.
>
> Because of this, it's best to put those in a separate directory. The
> command I use for haskell is similar to this:
>
> $ mkdir .gcroots
> $ nix-shell . --indirect --add-root .gcroots/dep
>
> That command creates .gcroots/dep-1, etc, one symlink for each dependency
> which keeps that dep alive.
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5623#issuecomment-74048047.
