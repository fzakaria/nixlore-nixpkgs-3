From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-uutf: 0.9.3 -> 0.9.4
Date: Tue, 08 Nov 2016 07:39:58 +0000
Message-ID: <20169.c259067103@nixpkgs.nixlore.dev>
In-Reply-To: <20169@nixpkgs.nixlore.dev>
References: <20169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20169#issuecomment-259067103
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is `cmdliner` propagated? You asked for advice about when to propagate or not an input. I would say the following.

If a package P depends on some package Q,
and if NO package that requires P can be build without also requiring Q,
then Q SHOULD be a propagated input of P.

In other words, if P needs Q and everything that needs P also needs Q,
then Q should be propagated.

As an example, consider the `sqlite3EZ` package: it provides a library that is basically a wrapper around the `sqlite3` library. Every program that links against `sqlite3EZ` has to also link against `sqlite3`. Therefore, the `sqlite3EZ` package propagates its `sqlite3` input.
