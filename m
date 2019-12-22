From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: improve description of community tools
Date: Sun, 22 Dec 2019 23:57:48 +0000
Message-ID: <75074.c568314130@nixpkgs.nixlore.dev>
In-Reply-To: <75074@nixpkgs.nixlore.dev>
References: <75074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75074#issuecomment-568314130
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most solutions can possibly have more than one version of a package in a closure.

This can easily happen if something in nixpkgs overrides a dependency in a `let`-block. That's a big no-no but is relatively commonplace in nixpkgs.

Take the following expression as an example: https://github.com/NixOS/nixpkgs/blob/ac4b42434a52ad4d0b728c9a59acae2a73df755e/pkgs/development/python-modules/poetry/default.nix.
It has an override of `cleo` https://github.com/NixOS/nixpkgs/blob/ac4b42434a52ad4d0b728c9a59acae2a73df755e/pkgs/development/python-modules/poetry/default.nix#L25.
This means that you cannot reasonably know which version of `cleo` this expression will use at runtime:
``` nix
{ buildPythonApplication, cleo, poetry }:
buildPythonApplication {
  propagatedBuildInputs = [
      poetry
      cleo
  ];
  ...
}
```

The _only_ safe way AFAIK to mix anything generated with nixpkgs is through `packageOverrides` which ensures a coherent python environment.
This is what `poetry2nix` is using and why it should be safe to pull in build systems and the like from  the nixpkgs set despite them not being in `poetry.lock`, given that they also do not use any local override shenanigans.

I have personally been bitten by this and ended up using an outdated version of `requests` in production which blew up at runtime despite passing all my tests...

I'm guessing the cause of this is not enough awareness/understanding of these mechanics by maintainers.
