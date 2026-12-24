From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Thu, 24 Dec 2026 01:20:23 +0000
Message-ID: <531657.c8015869450@nixpkgs.nixlore.dev>
In-Reply-To: <531657@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#issuecomment-8015869450
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding missing packuments:

I thought about fetching those too, just in case. At the moment I don't really see a need for them except some niche use cases maybe. I wonder what caused the lookup in Immich v3. I'll try to find out locally. In general, a frozen lockfile installation should never need packuments, but perhaps we could add support for them either using an extra flag or by introducing `fetcherVersion` in the future.

Actually, should we just add `fetcherVersion` right now? Who knows, maybe registry.npmjs.org will switch to Zstandard at some point and pnpm is going to expect those in the future.
