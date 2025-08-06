From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Wed, 06 Aug 2025 10:57:15 +0000
Message-ID: <61575.c3159604631@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-3159604631
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So you'd build every executable twice as well?

No, `.static` is not supposed to be another output. It's supposed to be a passthru that overrides the stdenv of the current package with an adapter to build/link *this* package statically.

Conceptually something like `passthru.static = finalAttrs.finalPackage.override { static = true; }`.

So `<pkg>` and `<pkg>.static` are two different packages, each built separately. They differ in how *their executables are linked* - not in which libraries they provide. Both use the same dependencies.
