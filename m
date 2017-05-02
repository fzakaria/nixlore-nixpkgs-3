From: "yuriaisaka" <yuriaisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagej: init at 150
Date: Tue, 02 May 2017 06:05:12 +0000
Message-ID: <25249.c298504907@nixpkgs.nixlore.dev>
In-Reply-To: <25249@nixpkgs.nixlore.dev>
References: <25249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25249#issuecomment-298504907
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm @7c6f434c @Mic92
Thanks very much for your comments!!

I will try to update the pull request to reflect the advises above:
- stop passing `lib` as a downward funarg to the package (use `stdenv.lib` instead)
- add an entry to `lib/maintainers.nix` and use it rather than putting a string literal to `meta.maintainers`
- return a derivation instead of a set (put the meta into the `imagej150` derivation and just return it)

Also I shall take this opportunity to
- recompute the diff from the current HEAD
- add some extra resources distributed by the upstream ("extra color lookup tables" and perhaps some macros) to the package
