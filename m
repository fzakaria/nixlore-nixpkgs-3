From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Fri, 07 Oct 2016 09:33:35 +0000
Message-ID: <18934.c252195738@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-252195738
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thomas Tuegel notifications@github.com writes:

> > I propose merging the following as a start (it deprecates the use of callPackage in emacsPackages, really, but prints a long-ish warning)
>
> Have you checked that this doesn't print a warning when you do
> `nix-instantiate`?
> Otherwise, `nix-env` will spew that warning even when the user isn't
> actually using `emacsPackages`. I've tried to deprecate packages this
> way before without success.

It doesn't seem to spew anything on nix-instantiate and nix-env when
evaluating other packages:
```
$ nix-env --file ./default.nix -i -A firefox
<silent>

$ nix-env --file ./default.nix -i -A emacsPackages.bbdb
<print the warning>
```
