From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Cross compilation changes, with enphasis on (haskell) GHC HEAD
Date: Wed, 19 Apr 2017 22:50:18 +0000
Message-ID: <24983.c295479704@nixpkgs.nixlore.dev>
In-Reply-To: <24983@nixpkgs.nixlore.dev>
References: <24983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24983#issuecomment-295479704
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not in charge of merges, but I think this is too much in one go. I suggest cherry-picking the "fixed cross compilation" and version bump commits into a separate PR, then rebasing this branch onto that one, then finding parts of the remaining changes that touch packages outside of ghc and separating them likewise.

Also extricate the changes to lib/ and stdenv/ into separate PRs, keeping the non-breaking changes from the ones that should have no impact on master.
