From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Use per-derivation sandbox profiles
Date: Sat, 21 Nov 2015 19:02:31 +0000
Message-ID: <11001.c158672633@nixpkgs.nixlore.dev>
In-Reply-To: <11001@nixpkgs.nixlore.dev>
References: <11001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11001#issuecomment-158672633
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy And it's specifically never substituted, which means that the derivation will have the same hash on host systems with different structures, but will always contain the dependencies that are specific to that system. I wanted to avoid a situation where people could have a copy of the profile substituted from Hydra that would cause link failures when building other packages.

I liked this solution better than using the pre-build-hook in Nix, though for all intents and purposes they're the same. Do you have a compelling argument for relegating the functionality back into Nix over keeping it here?
