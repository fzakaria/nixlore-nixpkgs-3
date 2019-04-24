From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/packagekit: make it not error out + test
Date: Wed, 24 Apr 2019 08:51:13 +0000
Message-ID: <60146.c486130560@nixpkgs.nixlore.dev>
In-Reply-To: <60146@nixpkgs.nixlore.dev>
References: <60146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60146#issuecomment-486130560
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of scope of this change, but this has polkit stuff so it probably needs to be in environment.systemPackages too.

Yikes, wasn't aware of that. We really should have a nicer way to deal with policykit rules than adding them to the global environment.

Leaving that out for now as we cannot actually do anything with policykit due to the missing backend, so it doesn't ever need elevated permissions.
