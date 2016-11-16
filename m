From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Wed, 16 Nov 2016 10:38:58 +0000
Message-ID: <18934.c260912528@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-260912528
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Michael Alan Dorman writes:

> I have changes that move a number of emacsPackages.\* to be references to emacsPackageNg.*.  Generally of the form:
> -    haskellMode = callPackage ../applications/editors/emacs-modes/haskell { };
> -    haskellMode = emacsPackagesNg.haskell-mode;
> 
> (and remove the corresponding file) hand-maintained expression.

And those should be one change per commit so that

> I have been reluctant to push them upstream because I am uncertain how
> to be sure they don't break anything.

if something breaks (and something will) one could easily revert only
that part.

Also note that doing

> -    haskellMode = emacsPackagesNg.haskell-mode;

might be incorrect, since both `emacsPackages` and `emacsPackagesNg`
have `emacs` parameter, and it should match. I.e. you'll need to
redefine `emacsPackagesNg` inside of `emacsPackages`.

> I'm interested in suggestions, even if they're somewhat manual
> (instantiate a shell with just that emacs package installed, verify it
> is available, turn on the major mode or evaluate a likely function,
> for instance).
> I'm happy to do the legwork of implementation, but I don't feel
> qualified to lead figuring out what the right process should be, so I
> would appreciate any suggestions.

That's a lot of work, and this testing doesn't guarantee anything since
many packages will load, but won't work as expected (yay! e-lisp!).

I would just skip that step and let people that use emacsPackages use
and test new expressions. Hopefully, emacsPackagesNg exists long enough
so that at least most of them would actually work.

> I have changes that move a number of emacsPackages.\* to be references to emacsPackageNg.*.  Generally of the form:

As for the rest, I would still stub them with

https://github.com/oxij/nixpkgs/commit/eab72e44382b8be3f3bcb7a107cf2e109b05958f
(top commit of
https://github.com/oxij/nixpkgs/tree/pkgs/deprecate/emacsPackages)

because it's helpful, and actually works as expected despite the comments above.

If I were motivated enough I would cherry pick (or not, whatever) that
top commit, do those stubbing changes, one per commit, and file a PR.
