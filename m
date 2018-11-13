From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-opencv: fix build and #47595
Date: Tue, 13 Nov 2018 09:59:25 +0000
Message-ID: <50192.c438206551@nixpkgs.nixlore.dev>
In-Reply-To: <50192@nixpkgs.nixlore.dev>
References: <50192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50192#issuecomment-438206551
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understood matters correctly: No.

At the moment opencv doesn't build in master.

The fix are two parts:

1. Remove `--with-ld=c++` from `Setup.hs`
2. Remove the configure flags `cabal2nix` generates.

Applying 1. doesn't change the cabal file, so I assumed, `cabal2nix` would still generate the configure flags, which we need to remove, so 2. is still necessary.

The part 1. will eventually be fixed, if a new version of opencv gets uploaded to hackage event.
The part 2. could be fixed in two ways, either (a) through that part of my pull request, or (b) through a change in `cabal2nix` (whatever that could be, should `cabal2nix` look at `Setup.hs`?)

So if we wait for the change of `Setup.hs` to hit hackage and hence nixpkgs, we don't need 1. in the pull request.

And if the maintainer of `cabal2nix` (I assume that is you?) decides to "fix" it, we wouldn't need 2. from my pull request.

Hopefully that is clearer now.
