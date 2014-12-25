From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules: Extract mkAliasDefinition from the rename.nix NixOS module.
Date: Thu, 25 Dec 2014 22:37:24 +0000
Message-ID: <5441.c68114566@nixpkgs.nixlore.dev>
In-Reply-To: <5441@nixpkgs.nixlore.dev>
References: <5441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5441#issuecomment-68114566
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not `mkAlias`?

The reasoning is simple, if this is supposed to be a something which is common and that should be used all the time, then it should be made convenient.  Otherwise, if this is something which is exceptional, or has some cost in terms of computation, then it should be made painful to use.

> Actually, now that I think about it, why do we have all these mk prefixes? What does it "make"?

Hum … that's a good point.  The main reason was that `if` was already taken by the language :D , and this `if` statement is really worth shortening the name to make it convenient.  Then the reason for the `mk` was that this was creating a property which is not executed at the same time.

I guess we could go for one major change over the next 2 years to rename all properties by removing the `mk` prefix for `make` by a simple `m` prefix for `module`.  Or we could go with an `o` / `mo` prefix for `options`, and a `c` / `mc` prefix for `config`.
