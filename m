From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Documentation indexes
Date: Wed, 19 Aug 2015 13:13:29 +0000
Message-ID: <9326.c132587392@nixpkgs.nixlore.dev>
In-Reply-To: <9326@nixpkgs.nixlore.dev>
References: <9326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9326#issuecomment-132587392
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti

>  Every package with info documentation has a `share/info/dir` file

That would be strange, because then it would generate a lot conflicts in
system-path `buildEnv` too, which I didn't notice.

  ls /nix/store/*/share/info/dir

shows a handful of packages like that. But they do exists, okay.

(Actually, with this PR merged I would suggest throwing them away in
installPhase.)

> What is required, really, is for all those `dir` files to be merged,
> and we don't have any mechanism in Nix that could easily do that (and
> one can debate whether such a mechanism is desirable in the first
> place).

And I'm suggesting adding a pice of code like
https://github.com/oxij/nixpkgs/commit/c6256c0e3e4292080b8574a483bdfce4b7d81b5f#diff-dcba170e079cd72958889058d01a4a02R142
to nix-env's buildenv. With that one will need to install `texinfo` into
user profile (which is strange, arguably) and the dir file would get
updated with all the info pages installed in that profile.

Merging info/dir files between profiles doesn't seem to be necessary (if
one to believe `man info`).
