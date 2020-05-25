From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update tensorflow-haskell dependencies.
Date: Mon, 25 May 2020 16:19:49 +0000
Message-ID: <88604.c633640905@nixpkgs.nixlore.dev>
In-Reply-To: <88604@nixpkgs.nixlore.dev>
References: <88604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88604#issuecomment-633640905
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Good catch, thanks!

I suspect that's because the `tensorflow-mnist-input-data` dependency, which is not on Hackage, and hence only defined in `configuration-tensorflow.nix` - cabal2nix doesn't know about it.

I suggest just unbreaking it in `configuration-tensorflow.nix` - you OK with that? Then I could make another patch.
