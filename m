From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchapt: fetching Debian-compatible packages
Date: Thu, 03 Nov 2016 01:57:45 +0000
Message-ID: <20072.c258049640@nixpkgs.nixlore.dev>
In-Reply-To: <20072@nixpkgs.nixlore.dev>
References: <20072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20072#issuecomment-258049640
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cklin I don't see this as policy as much as "the nix model", which today has two fundamental constructs: fixed-output derivations, for bringing things in from the outside world, and regular derivations, for building things out of the FO derivations and other derivations. If those two work properly together (i.e., builds are sandboxed), they should be deterministic modulo stuff that doesn't matter much.

My NixOS/nix#520 is an attempt to create a third construct to introduce certain forms of restricted nondeterminism in a first-class manner, since we often want those. My goal there was to try to introduce the nondeterminism in a way that doesn't silently creep into your builds, so that you can either lock down the nondeterminism if you want to, or at least know very explicitly where you're getting it.

Introducing nondeterminism today without anything explicit for it would be a step back for many of us: I use Nix in part because I love the determinism it gives me, and if an update in the outside world can subtly break my software, that's not appealing to me, even if I might magically get something better. Furthermore, because it's a departure from the "nix model" I mentioned earlier, it only sort of works by accident, and your ability to perform nix commands that reach out nondeterministically from inside nix builds is sort of accidental.

Does that make sense? I'd love to support the thing you're trying to do, but in a more constrained and explicit manner, rather than working around the current implementation shortcomings that make it hard for us to enforce today's deterministic build model (the sandboxed builds are slower so we don't have them on by default, or your thing wouldn't have worked in the first place).
