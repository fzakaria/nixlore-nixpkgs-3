From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc7 cannot be (cross-)built
Date: Fri, 22 Oct 2021 20:03:38 +0000
Message-ID: <88554.c949926089@nixpkgs.nixlore.dev>
In-Reply-To: <88554@nixpkgs.nixlore.dev>
References: <88554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88554#issuecomment-949926089
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since `cudatoolkit` and thus `nvcc` is distributed as a binary, it can only do host-host compilation (without hacking it up and with how the derivation is written, anyway). This to me seems to indicate that `gcc7` being specified there is correct, so having `gcc7` cross-building would be great.

If you're doing native building in the end, why not use a natively built compiler too? We already have aarch64-linux gcc7 in the hydra cache so you won't even have to build that.

In any case, pkgsCross.aarch64-multiplatform.gcc7 builds on current nixos-unstable (34ad3ffe08adfca17fcb4e4a47bb5f3b113687be) so I think this can be closed.
