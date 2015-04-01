From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: notmuch: revert 6258728, move sourceRoot setting to top-level
Date: Wed, 01 Apr 2015 16:20:02 +0000
Message-ID: <7102.c88540949@nixpkgs.nixlore.dev>
In-Reply-To: <7102@nixpkgs.nixlore.dev>
References: <7102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7102#issuecomment-88540949
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Nope. The thing you describe will become a problem when `src.name` will change (that is, when one overrides the `src` with another version), but the problem I fight here, as the commit message says, is that `fetchurl` and `fetchgit` generate very different derivations (a file and a directory respectively) and that requires more overrides for `notmuch` than one would expect.

I overridden `src`s of all the packages I fixed to my liking with paths to local repos. That's pretty much exactly it.
