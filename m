From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Partition all-cabal-hashes into case-insensitive-safe components.
Date: Sat, 14 Oct 2017 12:43:31 +0000
Message-ID: <30290.r69391391@nixpkgs.nixlore.dev>
In-Reply-To: <30290@nixpkgs.nixlore.dev>
References: <30290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30290#pullrequestreview-69391391
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The functionality provided by partition-all-cabal-hashes.c seems more general, i.e. I assume that many other projects have similar problems. Would it be possible to factor that tool out of `pkgs/data/misc/hackage` somehow?

Generally speaking, I'll drop all use of the "all-cabal-hashes" repo ASAP since this stuff if broken in several other ways, too, and we can find the hashes in the 01-index.tar.gz tarball from cabal-install anyway these days.
