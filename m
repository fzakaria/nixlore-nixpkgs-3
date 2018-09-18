From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.apple_sdk: update to 10.13
Date: Tue, 18 Sep 2018 01:11:21 +0000
Message-ID: <46699.c422220362@nixpkgs.nixlore.dev>
In-Reply-To: <46699@nixpkgs.nixlore.dev>
References: <46699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46699#issuecomment-422220362
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so it looks like `futimens` only appeared in 10.13, so we're unlikely to enable it for a while.

Basically, the issue we're guarding against is that `libSystem` is one of our very few impurities. Say for a moment that we didn't hide (or more precisely, whitelist) symbols like `futimens`: we build coreutils on a Hydra worker running 10.13, so we get a version of `touch` that expects `futimens` to exist. Then someone with Nix on 10.12 grabs coreutils from our binary cache and gets a linker error rather than a working tool.

The other option would be to somewhat purely "fork" our stdenv for each major macOS version, but it would mean a massive amount of rebuilds (and we're already pretty short on Mac builders) for comparatively low benefit, since the only real differences arise from subtle symbol changes in libsystem.
