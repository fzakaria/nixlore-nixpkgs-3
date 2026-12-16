From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-serve: Can't locate Nix/Config.pm in @INC (you may need to install the Nix::Config module)
Date: Wed, 16 Dec 2026 08:03:43 +0000
Message-ID: <596437.c7763536599@nixpkgs.nixlore.dev>
In-Reply-To: <596437@nixpkgs.nixlore.dev>
References: <596437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596437#issuecomment-7763536599
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-serve seems to be deprecated. E.g. the removal of the Perl bindings from the nix project to hydra was done despite knowing that nix-serve will be broken by this. See:

- https://github.com/edolstra/nix-serve/pull/72#issuecomment-4364158372
- https://github.com/NixOS/hydra/pull/1694#issuecomment-4364317384
- https://github.com/NixOS/nix/pull/15783

That IMO definitely needs a release note for NixOS as this breaks the `services.nix-serve` module in its default config. And an alternative for that module should be provided.
