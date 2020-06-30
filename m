From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Tue, 30 Jun 2020 10:32:49 +0000
Message-ID: <50891.c651709729@nixpkgs.nixlore.dev>
In-Reply-To: <50891@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#issuecomment-651709729
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMHO this is waaay too complex and specialized to have in the nixpkgs repository. I think it would be better to have this kind of module in a separate repository (e.g. as a flake).

I'll reduce this to take a list of entries, then, and put the `lib/` code into a separate repository. Nix flakes wasn't an option back then and the only reason to have it in `lib/` was that I did not find another way to make the functionality available to the user.

EDIT: The consequence of removing this functionality is, though, that the record database is practically forced to be monolithic. Every other nixos module would have to pull in the record-building functions from the outside, which would clearly not be compatible with upstream. No other nixos module could then supply DNS records. This is maybe acceptable, but I wanted to make that point known.

> Also, reminder that Nix is not a general-purpose language and it's definitely not an appropriate language in which to write parsers. That sort of thing is likely to be very slow and memory-hungry. (BTW, `lib` is supposed to be generic. There should never be a file named `lib/tinydns.nix`.)

Just to be clear, I did not write a parser anywhere. It is just a generator that takes nix attributes and outputs the data formatted for tinydns. The tinydns database is never parsed or interpreted.
