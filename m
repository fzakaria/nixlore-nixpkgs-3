From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: added gimp development version
Date: Sat, 10 Jan 2015 14:19:13 +0000
Message-ID: <5647.c69457320@nixpkgs.nixlore.dev>
In-Reply-To: <5647@nixpkgs.nixlore.dev>
References: <5647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5647#issuecomment-69457320
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @flosse: I compared gimp expressions git.nix and 2.8.nix. So, you need to add a one-liner preConfigure and a couple of extra packages to buildInputs (autoconf etc.). Other than that, the expressions look the same. I don't see why that couldn't be a local expression using overrideDerivation. Then you could update your package at will! No need to wait for PR to be merged, channel to be updated etc.
> 
> Allright, enough of my opinions on this matter :-)

The most comfortable workflow is: have a git snapshot in NixPkgs, update
it monthly, do a src-only override of the git-snapshot expression.

Maybe it's unfortunate... I am not sure that there is a universal set of
overrides that allows to build at least 70% of autotools-based 
git-snapshots without further configuration.
