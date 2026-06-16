From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 16 Jun 2026 21:40:20 +0000
Message-ID: <531657.c4723876069@nixpkgs.nixlore.dev>
In-Reply-To: <531657@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#issuecomment-4723876069
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616214020.TKDzNud7TqjhNP0caP9xYlGwkgOptyudy4g_bHXyNTY@z>

> Is the current `fetchPnpmCache` impl designed in a way that this could be supported, either in this PR or a followup?

`pnpmCacheConfigHook` is almost identical to importPnpmLock.nix's config hook. While I haven't tested it yet, it should also support importPnpmLock.nix.

> *also, do you think it is theoretically possible for a future impl to read the lockfile via `builtins.readFile` and "import" it to a FOD without relying on IFD? If not, what's blocking an eval-time approach?

The blocker is that we need to be able to parse YAML. I don't know if there is any feasible way to implement this in the near future apart from a parser written in Nix.

Nix plugins like [cargo-nix-plugin](https://github.com/anthropics/cargo-nix-plugin) as well as [WASM Modules](https://determinate.systems/blog/builtins-wasm/) can extend Nix to support YAML, but we probably won't be able to utilize these in nixpkgs.
