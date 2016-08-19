From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: Fixed-point combinator
Date: Fri, 19 Aug 2016 13:30:52 +0000
Message-ID: <17428.c241018799@nixpkgs.nixlore.dev>
In-Reply-To: <17428@nixpkgs.nixlore.dev>
References: <17428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17428#issuecomment-241018799
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pythonNew.<interpreter>.pkgs` makes total sense.

> I like that, however, it doesn't make it possible to build an interpreter without a package set. I wonder whether that really would be a problem.

Who cares? Nix is lazy enough avoid building the package set if you don't need it. It is only a potential package set.

> - `pythonNew.cpython27.pkgs` package set
> - `pythonNew.cpython35.withPackages` to build an env with packages
> - `pythonNew.pypy.buildEnv` to build an env

Okay

> - `pythonNew.pypy27.executable` name of Python executable

Huh ? Do you mean a string like "pypy27" ? In that case we already have `pythonNew.pypy27.name` as `pythonNew.pypy27` is a proper derivation.

> Also, what do you think of actually putting the interpreters directly in top-level, that is, merging the two sets so we get `pkgs.cpython27.pkgs`

Not sure what you mean here. I have considered putting packages directly under `pythonNew.cpython27`, as in `pythonNew.cpython27.django`. I like it, but it seems rather bold, and could easily conflict with some attributes of the `pythonNew.cpython27` derivation.

As for removing the `pythonNew` prefix, it looks like a great thing, but we may break many packages, right ?
