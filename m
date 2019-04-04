From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invalid instruction in libmpir
Date: Thu, 04 Apr 2019 09:15:27 +0000
Message-ID: <58950.c479818170@nixpkgs.nixlore.dev>
In-Reply-To: <58950@nixpkgs.nixlore.dev>
References: <58950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58950#issuecomment-479818170
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, it's from the mpir package:
/nix/store/nil03idsbz7gk4xpn424yy29v2mp0ma1-mpir-3.0.0/lib/libmpir.so.23.0.3

what's the proper way to rebuild the package?
`nix-build --rebuild` does not seem to work and `nixos-rebuild --repair` takes ages,
so guess I'd have to rm -rf it from /nix/store.. there's `nix-store --delete` but it also likes to remove dependencies,
then there's `nix-store --repair-path` which fails without binary cache,
