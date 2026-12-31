From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Thu, 31 Dec 2026 05:40:14 +0000
Message-ID: <581672.c8245518838@nixpkgs.nixlore.dev>
In-Reply-To: <581672@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#issuecomment-8245518838
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231054014.JgaP9h4K5Le7AKzRAfxtBe8xUcVm248dOcd96z9pdhM@z>

I followed @tebriel's excellent suggestion to switch to a flat attribute set of environment variables, rather than trying to maintain brittle TOML -> environment variable translation code long term. I dropped the `settings` option completely via `mkRemovedOptionModule`, and I introduced an `environment` option in its place. It's mildly uglier to configure, but the module code is a ton simpler now and we won't have to worry about a leaky abstraction.

Re-requesting reviews since this is a pretty large change to the PR.
