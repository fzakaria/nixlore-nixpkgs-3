From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Throw error for removed nix-repl attribute
Date: Sun, 26 Aug 2018 00:53:07 +0000
Message-ID: <45636.c416006078@nixpkgs.nixlore.dev>
In-Reply-To: <45636@nixpkgs.nixlore.dev>
References: <45636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45636#issuecomment-416006078
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deprecation is not something we can just gloss over. Every time I update my system with the latest nixos-unstable I need to go around fixing stuff that is now throwing errors. The errors this time were `attribute 'Gconf3' missing` and `attribute 'nix-repl' missing`. This is *not* good user experience, at all. We can't expect people to go through `git log` to find the commit that broke it and fix the error appropriately (which is what I had to do). Especially with something as widely included in configurations as `nix-repl`.

I actually started writing an RFC today for adding proper deprecation guidelines, which should hopefully bring removal of old code forward much faster.
