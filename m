From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells-environment: make environment.variables lazy
Date: Wed, 05 Feb 2020 19:59:24 +0000
Message-ID: <79289.c582585127@nixpkgs.nixlore.dev>
In-Reply-To: <79289@nixpkgs.nixlore.dev>
References: <79289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79289#issuecomment-582585127
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately `lazyAttrsOf` isn't a panacea against strictness. I described this in the docs, namely that it doesn't work 100% with `mkIf false`-style definitions, which is also apparent from ofborg's error, because it leads to
https://github.com/NixOS/nixpkgs/blob/419bc0a4cdc0f577062f6c439809f4bf6e3b0c63/nixos/modules/config/xdg/portal.nix#L57-L58

This is why `lazyAttrsOf` should only be used where either `mkIf` style definitions can't be used anyways (which is seldom the case, but an example is the one use introduced in https://github.com/NixOS/nixpkgs/pull/70138), or by making sure an unset value is somehow later processed/filtered, which is what I'm doing in https://github.com/NixOS/nixpkgs/pull/75584
