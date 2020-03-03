From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.monosat: Fix Python 3.8 build
Date: Tue, 03 Mar 2020 13:31:59 +0000
Message-ID: <81562.c593951222@nixpkgs.nixlore.dev>
In-Reply-To: <81562@nixpkgs.nixlore.dev>
References: <81562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81562#issuecomment-593951222
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, if your local Nix store already has the correct content addressed path it will not bother to fetch/validate it.

The problem here with `fetchpatch` is that patches are post-processed ("normalized") causing the hash to be different from the raw patch hash. This is often required as some repositories add a git version line and other tiny differences to their patches. Those obviously do not matter to the content so the hash we care about (here) is the hash after post-processing.

Can you (@acairncross) open a PR with the right hash? I was just about to do so myself. The correct hash that I am seeing corresponds to the hash that hydra sees: 1p2y0jw8hb9c90nbffhn86k1dxd6f6hk5v70dfmpzka3y6g1ksal
