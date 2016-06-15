From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inline-c-cpp fails to build on OS X (missing stdc++)
Date: Wed, 15 Jun 2016 01:53:15 +0000
Message-ID: <16213.c226067351@nixpkgs.nixlore.dev>
In-Reply-To: <16213@nixpkgs.nixlore.dev>
References: <16213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16213#issuecomment-226067351
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin has it but it's called "libc++" instead of "libstdc++". They should be approximately compatible I think. Elsewhere we just replace libstdc++ with libc++ on Darwin. like in https://github.com/NixOS/nixpkgs/blob/22ae90ae90c1cf9da2d838e6194b253a27f916ef/pkgs/development/haskell-modules/configuration-common.nix#L236

I wonder if there is a better way?
