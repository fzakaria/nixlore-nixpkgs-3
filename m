From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Put apple-source-releases in Hydra
Date: Fri, 19 May 2017 18:54:20 +0000
Message-ID: <25200.c302783486@nixpkgs.nixlore.dev>
In-Reply-To: <25200@nixpkgs.nixlore.dev>
References: <25200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25200#issuecomment-302783486
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see what's going on now. `pkgsFor "x86_64-linux"` is used to discover the platforms here https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release-lib.nix#L96, but a darwin only drv won't evaluate.

I think https://github.com/NixOS/nixpkgs/pull/22277 would fix this.
