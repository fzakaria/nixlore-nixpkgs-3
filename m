From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: explain assert condition -> package != null;
Date: Fri, 08 Jun 2018 09:54:21 +0000
Message-ID: <41650.c395712230@nixpkgs.nixlore.dev>
In-Reply-To: <41650@nixpkgs.nixlore.dev>
References: <41650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41650#issuecomment-395712230
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And `e1; e2` is `if e1 then e2 else False`

There is no such thing as `e1; e2` in Nix. The semicolon only makes sense as a separator in `let`…`in` or `assert` construct.

You could compare the `assert e1; e2` expression to `if`…`else` expression, but it would not return `false` in the `else` branch, but a [bottom](https://wiki.haskell.org/Bottom):


```haskell
if (if enableFeature then package !=null else True)
  then stdenv.mkDerivation rec {}
  else error "assertion failed"
```
