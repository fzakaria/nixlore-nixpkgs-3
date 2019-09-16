From: "steshaw" <steshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell's lib/links causes conflicts on Darwin
Date: Mon, 16 Sep 2019 23:59:58 +0000
Message-ID: <41069.c532002735@nixpkgs.nixlore.dev>
In-Reply-To: <41069@nixpkgs.nixlore.dev>
References: <41069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41069#issuecomment-532002735
X-GitHub-Login: steshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @domenkozar, that works in [my Haskell overlay](https://github.com/steshaw/shelly/blob/27b2c320a2fd2f0d0f01ee0b39a87478aaea9283/dotfiles/.config/nixpkgs/overlays/haskell.nix). I can now simply install with `nix-env -iA nixpkgs.brittany nixpkgs.hindent`.

 Is it preferable to use `enableSeparateBinOutput` over `justStaticExecutables`? Both seem to work equally well for my use case.
