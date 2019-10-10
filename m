From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] termonad: fix pcre dependency
Date: Thu, 10 Oct 2019 08:51:56 +0000
Message-ID: <70833.r299910564@nixpkgs.nixlore.dev>
In-Reply-To: <70833@nixpkgs.nixlore.dev>
References: <70833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70833#pullrequestreview-299910564
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good to me.

@mdorman Thanks for this fix.

Thanks everyone else for the quick reviews.

---------------------------------------------------------------------------

An alternative fix for this would be to send a PR to `cabal2nix` teaching it about the `libpcre2` library:

https://github.com/NixOS/cabal2nix/blob/5325ccdedb0604d71aac2213fa0d2d018ef02e07/src/Distribution/Nixpkgs/Haskell/FromCabal/Name.hs#L16-L26

(I think this is the correct place, although there might be another list for pkg-config dependencies...)

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
