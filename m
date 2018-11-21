From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeXLive pygmentex package has a Python 2 script that does not work
Date: Wed, 21 Nov 2018 00:18:53 +0000
Message-ID: <10885.c440478351@nixpkgs.nixlore.dev>
In-Reply-To: <10885@nixpkgs.nixlore.dev>
References: <10885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10885#issuecomment-440478351
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for necromancing this (should I have opened a new issue instead?), but it doesn't "just work" @romildo – or needs further documentation on how to use it:

The `pygmentex` created by building the pygmentex texlive package can not find the `pygments` module.

`nix-shell -E "with import <nixpkgs> {}; (pkgs.texlive.combine { inherit (pkgs.texlive) scheme-small pygmentex; })"` gives us such an environment, just try running the `pygmentex` command from there -> `ImportError: No module named pygments`

The `pkgs.pygmentex` package though provides a `pygmentex.py` executable which works just fine and finds the needed pygments python module.

So how to combine these both packages?
In particular I ran into this when trying to use the `minted` texlive package, as that seems to directly invoke the `pygmentex` executable during build.

Issue appears on release-18.09
