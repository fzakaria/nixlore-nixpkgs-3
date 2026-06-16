From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 16 Jun 2026 19:42:12 +0000
Message-ID: <531657.c4722761065@nixpkgs.nixlore.dev>
In-Reply-To: <531657@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#issuecomment-4722761065
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616194212.rJRxQmwtGOvCQoz6yYBj0ezniTpV5cOkbsfu5VEfln4@z>

> The primary difference is that the cache is built in a fixed-output-derivation, exchanging the need for IFD for a fixed output hash.

Some other language-specific tooling, like the rust cargo-lock tooling, supports _both_ "import local lockfile" and "fetch with outputHash" usage patterns. Even if the import approach relies on IFD\* and cannot be used in nixpkgs, it may still be valuable to include an `importPnpmLock` impl in nixpkgs for out-of-tree users.

Is the current `fetchPnpmCache` impl designed in a way that this could be supported, either in this PR or a followup?

\*also, do you think it is theoretically possible for a future impl to read the lockfile via `builtins.readFile` and "import" it to a FOD without relying on IFD? If not, what's blocking an eval-time approach?
