From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Tue, 30 Jun 2020 10:09:11 +0000
Message-ID: <50891.c651697773@nixpkgs.nixlore.dev>
In-Reply-To: <50891@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#issuecomment-651697773
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO this is waaay too complex and specialized to have in the nixpkgs repository. I think it would be better to have this kind of module in a separate repository (e.g. as a flake).

Also, reminder that Nix is not a general-purpose language and it's definitely not an appropriate language in which to write parsers. That sort of thing is likely to be very slow and memory-hungry. (BTW, `lib` is supposed to be generic. There should never be a file named `lib/tinydns.nix`.)
