From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `stack setup` fails to compile a sanity check
Date: Wed, 11 Jan 2017 12:15:02 +0000
Message-ID: <21744.c271853951@nixpkgs.nixlore.dev>
In-Reply-To: <21744@nixpkgs.nixlore.dev>
References: <21744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21744#issuecomment-271853951
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> my `ld` executable comes from Nix too, and I have libgmp installed in Nix.

There is not such thing as installing something "in Nix". The Nix `ld` has no default paths whatsoever. If you want it to find `libgmp`, then you'll have to tell it (or rather, tell `stack`) where to look for it.

> how can I make the same resource available to tools I use under Nix, without being inside a Nix-shell.

You have to configure appropriate search paths, i.e. those that `nix-shell` configures for you when running inside of it.
