From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] stdenv: inherit `src.meta` to allow moving most of `meta` into `src.meta`
Date: Mon, 19 Feb 2018 14:31:03 +0000
Message-ID: <35075.c366709530@nixpkgs.nixlore.dev>
In-Reply-To: <35075@nixpkgs.nixlore.dev>
References: <35075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35075#issuecomment-366709530
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> @@ -36,7 +36,7 @@ let
>            package = args.package or (lib.attrByPath path (throw "Invalid package attribute path `${toString path}'") pkgs);
>          in "<listitem>"
>          + "<para><literal>pkgs.${name} (${package.meta.name})</literal>"
> -        + lib.optionalString (!package.meta.evaluates) " <emphasis>[UNAVAILABLE]</emphasis>"
> +        + lib.optionalString (!package.meta.available) " <emphasis>[UNAVAILABLE]</emphasis>"

>> could the `broken` attribute be re-used there?
> I think `broken` has a more narrow meaning (this stopped working where it worked before), and the check also includes `platforms` and `license`?

Right. `broken` is set by expression authors, `evaluates`/`available` is a cheap (because `tryEval` on derivation `.outPath` is not cheap, as it computes all the hashes) approximation of the result of trying to actually evaluate the expression (hence the old name).

With current implementation of check-meta `broken` implies `!available`, unless custom check-meta error handler decides its fine for a select package to be broken.
