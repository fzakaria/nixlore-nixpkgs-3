From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, bintools-wrapper: simply symlink man and info outputs
Date: Thu, 06 Sep 2018 09:41:08 +0000
Message-ID: <46115.c419031710@nixpkgs.nixlore.dev>
In-Reply-To: <46115@nixpkgs.nixlore.dev>
References: <46115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46115#issuecomment-419031710
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, I put the split version (lets call it "demo", of which #46119 is a piece) into `stdenv/bintools-cc-symlink-split` branch.

Note that those pinned `propagateDoc` mean that wrappers on master currently produce a bunch of empty outputs.

Hence, I think, there's no real point reverting those reverts in pieces, let's merge in a single hunk and bite the mass rebuild bullet.

I reset this branch back to the original version and simplified it a tiny bit more.
