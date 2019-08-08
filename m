From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename several GNOME3 options
Date: Thu, 08 Aug 2019 00:16:03 +0000
Message-ID: <66302.c519313951@nixpkgs.nixlore.dev>
In-Reply-To: <66302@nixpkgs.nixlore.dev>
References: <66302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66302#issuecomment-519313951
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree that `programs.` namespace makes more sense for these options. I would keep sushi in services since it is not really usable on its own.

Renaming options is actually less intrusive than the package renames since we have `mkRenamedOptionModule` so I would not fear it.

We could make automatic service registration for all packages installed to one of `NIX_PROFILES` but for packages run directly from result directory, we would need some sort of daemon watching profiles. We were [talking](https://logs.nix.samueldr.com/nixos/2019-08-05#2456128) about it on IRC few days ago.
