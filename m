From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "LTS Haskell 14.0"
Date: Sun, 11 Aug 2019 22:03:56 +0000
Message-ID: <66493.c520264858@nixpkgs.nixlore.dev>
In-Reply-To: <66493@nixpkgs.nixlore.dev>
References: <66493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66493#issuecomment-520264858
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the problem is that while @peti fixed the package being broken with https://github.com/NixOS/nixpkgs/commit/c4d321494e993365621a9844e930f87df0d87a00, he didn't remove `hpack` from the list of packages marked as broken, meaning when `hackage-packages.nix` was regenerated, it still ended up being marked as broken

I can fix this manually, PR(s) incoming in a bit
