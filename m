From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: improve description of community tools
Date: Fri, 06 Dec 2019 02:48:29 +0000
Message-ID: <75074.rc354644907@nixpkgs.nixlore.dev>
In-Reply-To: <75074.patch.edf3b08846df@nixpkgs.nixlore.dev>
References: <75074@nixpkgs.nixlore.dev> <75074.patch.edf3b08846df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75074#discussion_r354644907
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -865,11 +865,15 @@ Note: There is a boolean value `lib.inNixShell` set to `true` if nix-shell is in
> [...]
> -- [pypi2nix](https://github.com/nix-community/pypi2nix): Generate Nix expressions for your Python project. Note that [sharing derivations from pypi2nix with nixpkgs is possible but not encouraged](https://github.com/nix-community/pypi2nix/issues/222#issuecomment-443497376).
> -- [python2nix](https://github.com/proger/python2nix) by Vladimir Kirillov.
> +- [pypi2nix](https://github.com/nix-community/pypi2nix): generate Nix expressions for Python packages.
> +- [pip2nix](https://github.com/nix-community/pip2nix): generate Nix expressions for Python packages.
> +- [nixpkgs-pytools](https://github.com/nix-community/nixpkgs-pytools): tools for removing the tedious nature of creating nixpkgs derivations.
> +- [poetry2nix](https://github.com/nix-community/poetry2nix): turn Poetry projects into Nix derivations without the need to actually write Nix expressions.
> +
> +Note that pypi2nix maintains a separate package tree from nixpkgs, so Python package derivations from pypi2nix and nixpkgs [should not be used together](https://github.com/nix-community/pypi2nix/issues/222#issuecomment-443497376). But Python package derivations from pip2nix or nixpkgs-pytools can be used together with those from nixpkgs.

The part that's confusing here is it leaves out poetry2nix, can it be used together with nixpkgs?
If it can, can we phrase this like, 
```
should not be used together. The other tools mentioned don't have this limitation.
```
