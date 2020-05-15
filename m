From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Fri, 15 May 2020 12:33:33 +0000
Message-ID: <85542.c629210002@nixpkgs.nixlore.dev>
In-Reply-To: <85542@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#issuecomment-629210002
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I sometimes wonder whether all this rebuilding we do with Nix is worth
> it. Yes, it comes with great benefits but also huge costs. Cases like
> these make me think whether we should aim for a trade-off where we
> recognize that we bootstrap for production but use binaries for
> testing. Of course, given master/unstable is used by many as their
> main system that still gets difficult. At the same time, these couple
> of hours hardly make a dent in the overall building time of Nixpkgs,
> but they do for individuals as @mic92 pointed out.

Either https://github.com/NixOS/rfcs/pull/17 or
https://github.com/NixOS/rfcs/pull/62 should allow us to fully bootstrap
without the rebuild penalty.

So even if we have to do periodic binary generation for now (which I
still think shouldn't be the default since most people will be using the
Hydra-built rustc), we have a path to full bootstrapping for everybody,
with those RFCs.  So we'll want this then, for sure.
