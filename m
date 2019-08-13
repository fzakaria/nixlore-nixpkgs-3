From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: Properly clean up static/shared distinction
Date: Tue, 13 Aug 2019 18:42:46 +0000
Message-ID: <66490.c520958467@nixpkgs.nixlore.dev>
In-Reply-To: <66490@nixpkgs.nixlore.dev>
References: <66490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66490#issuecomment-520958467
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought that's passed in general, is there an exception for zlib somehwere that I could refer to?

Ah I see: https://github.com/NixOS/nixpkgs/blob/6490f9c740092e61ab5fe3e73a71f665b82cd78a/pkgs/stdenv/generic/setup.sh#L993-L998

This greps for `enable-static` in the `./configure` file, and zlib's handwritten one doesn't have that.

> I'm a little bit surprised this needs to be a mass rebuild

I've pushed a fix that should avoid mass rebuilds, with extra commentary for rationale.
