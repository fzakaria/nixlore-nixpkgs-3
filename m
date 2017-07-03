From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Include darwin in isUnix
Date: Mon, 03 Jul 2017 22:38:58 +0000
Message-ID: <27089.c312744826@nixpkgs.nixlore.dev>
In-Reply-To: <27089@nixpkgs.nixlore.dev>
References: <27089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27089#issuecomment-312744826
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Are you sure the `runTests` function used in `misc.nix` and `systems.nix` tests are actually running anything?  I think you might be using, and that the `nix-instantiate` command does not do what you expect.

https://github.com/NixOS/nixpkgs/blob/5d5c0d590f35934bab23aadc2e1d8d6b6b2118b0/nixos/lib/testing.nix#L40

It might be worth to add an expected failing test, to check that the `runTests` does catch simple failures.
