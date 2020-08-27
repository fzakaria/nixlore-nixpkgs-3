From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Distribute `nixos-rebuild` with non-nixos nix distribution
Date: Thu, 27 Aug 2020 22:49:13 +0000
Message-ID: <44135.c682229137@nixpkgs.nixlore.dev>
In-Reply-To: <44135@nixpkgs.nixlore.dev>
References: <44135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44135#issuecomment-682229137
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like bringing nixos into scope was a side effect of how it was implemented. Wouldn't it be possible to move nixos-rebuild into a regular nixpkgs package and reference that from nixos?

(~On another note does anyone know how to install it using nix-env instead of nix-shell? I can't get it to work~ `nix-env -i -E 'e: ((e.nixpkgs {}).nixos{}).nixos-rebuild'`)
