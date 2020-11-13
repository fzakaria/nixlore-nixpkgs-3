From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shellFor with callCabal2nix puts all the package's src into the store instead of just package.yaml
Date: Fri, 13 Nov 2020 05:03:35 +0000
Message-ID: <86775.c726516558@nixpkgs.nixlore.dev>
In-Reply-To: <86775@nixpkgs.nixlore.dev>
References: <86775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86775#issuecomment-726516558
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that this could be fixed by making this line compare name (and version) instead of outpath: https://github.com/nixos/nixpkgs/blob/6586a9cdbe2db167bd36f3cc2df0edff1df43f25/pkgs/development/haskell-modules/make-package-set.nix#L366

It wouldn't be quite the same, but does it make any difference?
