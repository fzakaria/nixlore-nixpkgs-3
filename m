From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: Fixed-point combinator
Date: Fri, 19 Aug 2016 14:08:02 +0000
Message-ID: <17428.c241028136@nixpkgs.nixlore.dev>
In-Reply-To: <17428@nixpkgs.nixlore.dev>
References: <17428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17428#issuecomment-241028136
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Who cares? Nix is lazy enough avoid building the package set if you don't need it. It is only a potential package set.

Its more that if you want to build just the interpreter you have to pass in something looking like a package set. Or, actually, we build the package set inside the derivation of the interpreter. That way you can easily override the interpreter without fighting to get the package set to use the updated interpreter.

> Huh ? Do you mean a string like "pypy27" ? In that case we already have pythonNew.pypy27.name as pythonNew.pypy27 is a proper derivation.

I was referring to one of the attributes that is currently passed through.

> As for removing the pythonNew prefix, it looks like a great thing, but we may break many packages, right ?

No, we won't, since we don't use the `cpython` prefix anywhere, and furthermore, if we would make `pkgs` an attribute of the interpreter not much really changes for other expressions.

> If you want something more flat, we could even go with .cpython35.django.
> In this case, .python35 would be a package set augmented with utilities like withPackages and buildEnv. The real python interpreter would be located in .cpython35.python.
> 
> How badly would we break nixpkgs with this scheme ?

Nothing really, if you pass `.cpython27` instead of what is now `.pythonPackages`. But my preference would be to have a separate attribute `pkgs` since I find adding packages directly to the passthru of the interpreter rather messy.
