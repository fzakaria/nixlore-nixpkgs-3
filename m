From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Fri, 22 Jun 2018 14:40:28 +0000
Message-ID: <41340.c399465674@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-399465674
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My cabal PR has been merged which should provide a temporary mitigation: https://github.com/haskell/cabal/pull/5356

For the long run we still have to fix GCC upstream to not use the length-limited `COLLECT_GCC_OPTIONS` environment variable for passing things around.
