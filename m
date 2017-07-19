From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixpkgs: poor mans doc blocks wip / rfc / etc
Date: Wed, 19 Jul 2017 13:33:58 +0000
Message-ID: <27394.c316388705@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394#issuecomment-316388705
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This indeed looks awesome. Not sure why self is passed into __functor, looks to me like it makes optimizations kind of hard.

nix doesn't bind the function to the object's context so there wouldn't be a way to parameterize the function. It's more obvious with `__toString` where a reference to `self` is necessary most of the time. It's a bit like python in that regard.
