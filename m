From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC too big for Hydra (aarch64 ATM)
Date: Tue, 03 Sep 2019 07:26:07 +0000
Message-ID: <66277.c527339027@nixpkgs.nixlore.dev>
In-Reply-To: <66277@nixpkgs.nixlore.dev>
References: <66277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66277#issuecomment-527339027
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last successful 8.6.5 had docs with NarSize 252 MiB, so that wouldn't be enough, according to Graham:
> On Aarch64, when it passes, the output is 400-500MiB larger at 2040 MiB.

I expect the real issue isn't nix-specific and belongs better upstream, but in the meantime I'd expect we provide at least _some_ binaries.  Besides the older ghc version, bypassing the limit might be a nice way (perhaps temporarily and specifically for this case), but I have no idea how to do that.
