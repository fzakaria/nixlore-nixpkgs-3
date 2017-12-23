From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: clarify package and module option naming
Date: Sat, 23 Dec 2017 13:39:59 +0000
Message-ID: <31668.c353726670@nixpkgs.nixlore.dev>
In-Reply-To: <31668@nixpkgs.nixlore.dev>
References: <31668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31668#issuecomment-353726670
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a lot of changes to nixpkgs I think those rules should be
simplified to:

* camelCase for library functions and variables,

* lisp-style for everything else (because everything else usually refers
  to packages, and you don't want to mangle package names).

For instance, I think the package arguments/options should be lispified
too. Reasoning:

* both `withX` and `x11Support` (or `withJack` and `jackSupport`, etc)
  are equally bad:

    * `with*` in camelCase mangles package names,

    * `*Support` is bad for sorting (e.g. when you want to generate a man
      which lists all packages with all their options).

The latter is not implemented yet, but see #32424 for how I use that
kind of sorting for configuration.nix(5) manpage.

After a lot of options added to a lot of packages (see my other PRs, I
do that a lot, see my comments in #12877 for why) I would prefer package
options to be named with `with-<package>` or even just Gentoo-like
`use-<package>` scheme (because they are exactly like Gentoo use flags
as #12877 says).
