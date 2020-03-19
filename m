From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Thu, 19 Mar 2020 01:29:47 +0000
Message-ID: <82342.c600939455@nixpkgs.nixlore.dev>
In-Reply-To: <82342@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#issuecomment-600939455
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a great change in general.  Build performance optimizations aside, this is also arguably superior on its own right: we're shipping optimizied binaries built against optimized libraries, but previously we were running the test suite against debug libs. This gets us closer to testing what we're deploying.  The fact that it basically halves our compilations is nice too  :) 

That said, after trying several successfully, I think I found a package that has issues.  (It builds on master, and still fails when this PR is rebased onto master.)

@GrahamcOfBorg build zcash
