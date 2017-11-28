From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem Installing GHC on Raspberry Pi 3
Date: Tue, 28 Nov 2017 10:45:43 +0000
Message-ID: <31666.c347484436@nixpkgs.nixlore.dev>
In-Reply-To: <31666@nixpkgs.nixlore.dev>
References: <31666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31666#issuecomment-347484436
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalhauge Finally got around to looking into your issue. I'm building GHC 8.0.2 now for `aarch64-linux`. It's taking awhile, but I'll update this comment later when the build has finished.

**edit 1** It ran out of memory, but got well past the point where you had issues. Unfortunately, I'll have to up the swap and start over again, but I think it looks promising.

**edit 2** It finally built! It took about 12 hours and I had to bump the swap up to 4GB on my Jetson TX1 with 4GB RAM. Here is the output of `ghc --info`: https://gist.github.com/dhess/f612eef069d6c6463fae9ca7e12c1a73

Also, I've now published this overlay as part of https://github.com/quixoftic/quixops-modules. If you clone that repo somewhere and then point your overlays to the `quixops-modules/overlays/haskell.nix` overlay, you can build the exact same derivations I'm building.
