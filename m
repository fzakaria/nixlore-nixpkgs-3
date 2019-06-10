From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nim: 0.19.4 -> 0.20.0
Date: Mon, 10 Jun 2019 14:55:35 +0000
Message-ID: <62845.c500447296@nixpkgs.nixlore.dev>
In-Reply-To: <62845@nixpkgs.nixlore.dev>
References: <62845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62845#issuecomment-500447296
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think tzdata was only added as a dependency to fix the path `/usr/share/zoneinfo` in the test case `./tests/stdlib/ttimes.nim`. So it's only needed during the checkPhase and not as a buildInput.

You mean this?
https://github.com/NixOS/nixpkgs/blob/567a05f6ab1ae35ffc076959aed188e27a74b190/pkgs/development/compilers/nim/default.nix#L69

In that case we could drop it from `nativeBuildInputs`. Or otherwise move to `checkInputs`.
