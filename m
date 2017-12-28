From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: can not use imperatively installed packages as libraries
Date: Thu, 28 Dec 2017 11:56:40 +0000
Message-ID: <10597.c354277392@nixpkgs.nixlore.dev>
In-Reply-To: <10597@nixpkgs.nixlore.dev>
References: <10597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10597#issuecomment-354277392
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/25985 I propose using a `sitecustomize.py` for `PYTHONPATH` manipulation. We could write a `sitecustomize.py` that searches in `$NIX_PROFILES` for `site-packages` and adds those with `site.addsitedir` (like e.g. https://github.com/NixOS/nixpkgs/pull/792).

The question would then be, how to enable this feature. There are I think two methods:
1. rebuild Python derivation so it includes the `sitecustomize.py`. That would require rebuilding all packages as well.
2. composition using e.g. `python.buildEnv`. Shebangs in packages will however still point to the original Python build.

The suggestion

> it'd be easy to have a pure / clean python by simply clearing $NIX_PROFILES

is not acceptable, as that would change the default.
