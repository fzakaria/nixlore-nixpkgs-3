From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: extracting package information from PyPI (WIP)
Date: Sun, 13 Dec 2015 11:23:43 +0000
Message-ID: <11587.c164248457@nixpkgs.nixlore.dev>
In-Reply-To: <11587@nixpkgs.nixlore.dev>
References: <11587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11587#issuecomment-164248457
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar but that doesn't help with building the final expression, right? When building those expressions it would have to download the source archives again. If we would store all the archives in the Nix store, then the cache that `pypi2nix` creates/needs could just consist of symlinks to each source archive in the store. Anyway, it's a minor thing, and likely harder to implement compared to what it is worth.
