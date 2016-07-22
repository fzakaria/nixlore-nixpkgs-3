From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs-webkit
Date: Fri, 22 Jul 2016 13:13:34 +0000
Message-ID: <16199.c234540157@nixpkgs.nixlore.dev>
In-Reply-To: <16199@nixpkgs.nixlore.dev>
References: <16199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16199#issuecomment-234540157
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction to my previous statement: Installing python packages to your profile will _not_ set `PYTHONPATH`. Instead you should define your dev-environment as a derivation and `nix-shell` into it.

We might consider having `emacsWithPackages` pick up shell hooks in a generic way, since emacs is, in fact, a shell. For python this would facilitate a complete reuse of https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/generic/wrap.sh, which would put us in a good place compatibility-wise and possibly solve the same problem for other language environments, but it might lead to a lot of complexity and unforseeable bugs.

An alternative would be to have `emacsWithPackages` add `(setenv "PYTHONPATH" ..)` and similar clauses to `site-start.el`, on a per-package basis, which would have only a local impact and facilitate custom fixes, but create more maintenance burden and lead to duplicate logic, that could get out of sync.
