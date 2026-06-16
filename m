From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 16 Jun 2026 22:28:01 +0000
Message-ID: <531657.c4724155987@nixpkgs.nixlore.dev>
In-Reply-To: <531657@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#issuecomment-4724155987
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616222801.vEgEbDCsQ5I7iFnKZWiBV2WRVh-Q1IWlbTQjn9BL9iU@z>

> The blocker is that we need to be able to parse YAML. I don't know if there is any feasible way to implement this in the near future apart from a parser written in Nix.

Indeed. We'd need a nix parser to avoid IDF. Maybe we could get away with an initial nix-yaml parser that only implements the subset of yaml used by pnpm lockfiles?

I guess we could explore whether that's worth having by limiting IFD to _only_ running `yaml2json`, then doing everything else with the `importJSON` result. If that's possible, then we prove that yaml parsing is the only real blocker.

Maybe pnpm packages with in-tree lockfiles would already benefit from that, as they could convert yaml2json in their update-scripts?

---

Anyway, I'm steering the discussion off-topic for this PR. Thanks for answering my curiosity!
