From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Thu, 13 Feb 2020 20:55:06 +0000
Message-ID: <41340.c585967089@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-585967089
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. `NIX_LDFLAGS` already contains duplicated `-L` flags, sneaking them past Cabal directly to the linker.

I've developed a hacky workaround for this, which that deduplicates `NIX_*LDFLAGS` variables straight in your `preConfigure`:

[`nix-env-flags-deduper.py `](https://gist.github.com/nh2/fc01e3652b55e36a6a03f4295c3e8388)
