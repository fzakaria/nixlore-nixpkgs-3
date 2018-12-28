From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dpkg complains about rm missing from path
Date: Fri, 28 Dec 2018 06:40:25 +0000
Message-ID: <52987.c450300726@nixpkgs.nixlore.dev>
In-Reply-To: <52987@nixpkgs.nixlore.dev>
References: <52987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52987#issuecomment-450300726
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably not what you want to hear, but if I were you I would write a proper derivation for this package and then use ```dpkg -x``` to unpack it and shift the various parts into place.

It does look like ```dpkg``` in nix is broken - you do have a valid point, but I doubt this particular use case sees a lot of real life action so it is unlikely to be well maintained.
