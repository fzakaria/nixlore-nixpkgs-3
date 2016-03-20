From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] Use fix and extend function for all-packages.nix
Date: Sun, 20 Mar 2016 21:54:31 +0000
Message-ID: <14000.c199039134@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000#issuecomment-199039134
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like some more testing to make sure that cross-compilation

In fact, when running nox-review, we are already generating a package which uses a cross compiler, and do that by setting crossSystem.  So this is actually tested by nox-review.

> and `~/.nixpkgs/config.nix`

I already have a non-empty config.nix, so I will double check that these are getting the same sha.

For the override of stdenv packages, I honestly do not see much value, except adding debug symbols to them and I would be fine to restore the old behaviour back, if requested.
