From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: explain assert condition -> package != null;
Date: Fri, 08 Jun 2018 00:51:14 +0000
Message-ID: <41650.c395611003@nixpkgs.nixlore.dev>
In-Reply-To: <41650@nixpkgs.nixlore.dev>
References: <41650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41650#issuecomment-395611003
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you noticed `->` is an logical implication operator, just like `&&` is a logical conjunction and `||` a logical disjunction. It might be confusing for people with Haskell background, but Nix uses `:` for functions and `->` is clearly described in the [Operators section](https://nixos.org/nix/manual/#sec-language-operators) of the NIx manual.

> And if, after binding values to variables, expression `package !=null` evaluates to `False`, so all that `assert` expression evaluates to `False`, which puts False in the global scope on that Nix (package) expression, which as result throws Error, so evaluation/build stops.

There is no scope manipulation, evaluation is just stopped when the assertion evaluates to `false`.

> And moreover.
> 
> Manual shows:
> ```nix
> assert e1; e2;
> ```
> 
> Which is the same as
> ```nix
> assert e1 -> e2;
> ```

Neither of your examples is valid code – the first one has an extra final semicolon and the second is missing the resulting value. The `assert` construct is an expression just like every other syntax element in Nix. You can compare it with `let`…`in` construct, which uses `in` instead of semicolon to separate the returned value.

Basically it has the form `"assert" EXPR1 ";" EXPR2`, which is evaluated as follows: evaluate `EXPR1`, if `false` halt, else evaluate `EXPR2` and let the value of the construct be the evaluated value. It could be expressed as the following Haskell code `if expr1 then error "assertion failed" else expr2`.
