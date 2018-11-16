From: "bsima" <bsima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add flexmock, sqlalchemy-utils, pgpy, and py-gfm
Date: Fri, 16 Nov 2018 18:30:01 +0000
Message-ID: <50328.c439483915@nixpkgs.nixlore.dev>
In-Reply-To: <50328@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328#issuecomment-439483915
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Robert Schütz <notifications@github.com> writes:

> dotlambda requested changes on this pull request.
>
> The requested changes should be done for the packages I didn't comment on as well.

Okay, I think I covered all of them. They all have meta, metaintainers, etc.

> You might want to read through https://nixos.org/nixpkgs/manual/#python again.

Looking at the contributing guidelines, this is what I see:

> Python libraries are called from python-packages.nix and packaged with
> buildPythonPackage. The expression of a library should be in
> pkgs/development/python-modules/<name>/default.nix. Libraries in
> pkgs/top-level/python-packages.nix are sorted quasi-alphabetically to
> avoid merge conflicts.

Check.

> Python applications live outside of python-packages.nix and are packaged
> with buildPythonApplication.

None of these are apps.

> Make sure libraries build for all Python interpreters.

I think they all succeed. I'll look into testing this thoroughly over
the weekend or next week.

> By default we enable tests. Make sure the tests are found and, in the
> case of libraries, are passing for all interpreters. If certain tests
> fail they can be disabled individually. Try to avoid disabling the tests
> altogether. In any case, when you disable tests, leave a comment
> explaining why.

Only one package failed to find the tests, and I added a comment
explaining that.

> Commit names of Python libraries should reflect that they are Python
> libraries, so write for example pythonPackages.numpy: 1.11 -> 1.12.

Check.

> Attribute names in python-packages.nix should be normalized according to
> PEP 0503. This means that characters should be converted to lowercase
> and . and _ should be replaced by a single - (foo-bar-baz instead of
> Foo__Bar.baz )

Check.

Okay, anything else I can do?
