From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for building on Mac OS X 10.10 (Yosemite)
Date: Thu, 08 Jan 2015 21:12:57 +0000
Message-ID: <5648.c69250114@nixpkgs.nixlore.dev>
In-Reply-To: <5648@nixpkgs.nixlore.dev>
References: <5648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5648#issuecomment-69250114
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few minor Yosemite issues I know of which are not addressed in this commit (we have workarounds on our local branch that are not yet suitable for submission):
- There are changes needed to at least 4 Haskell packages, but those changes need to go through `cabal2nix`.
- `wget` fails its tests on Yosemite.
- `bup` fails to build (demanding `gcc`), which causes `git-annex` to fail to build.
