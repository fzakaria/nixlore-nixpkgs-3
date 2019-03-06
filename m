From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replacement of openssl with libressl with a overlay results in evaluation failures
Date: Wed, 06 Mar 2019 23:55:42 +0000
Message-ID: <56994.c470325286@nixpkgs.nixlore.dev>
In-Reply-To: <56994@nixpkgs.nixlore.dev>
References: <56994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56994#issuecomment-470325286
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that is a bad interaction with #56067. I see the following possible solutions:

- generalize `fetchurl` into a function that would take "overriden-`openssl`-generator" as an argument,

  it will be very ugly,

- check `openssl` package name in `fetchurl` expression and override it differently for `libressl`,

  okay-ish, I guess,

- use `overrideWithScope` of #44196 in `fetchurl` to override to `openssl`,

  merging #44196 will bloat allocations metric even more, AFAICS, so I'd consider this way to be undesirable from performance standpoint,

- use `extraScope` of #56227 to just set `openssl = libressl` in `extraScope`, `fetchurl` will use `openssl`, the rest will work via `libressl` as expected,

  simple, but does not give the ideal result,

- make it a use-flag of #56227, replacing `openssl` with `libressl` is a common enough thing to have an option for this and properly implement it declaratively, IMHO,

  the best way IMHO, but it needs #56227 to be merged, and it doesn't seem likely it would to be merged soon, if at all,

- revert #56067,

  architecturally undesirable.
