From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] sage: use proper overlays
Date: Wed, 18 Jul 2018 20:11:40 +0000
Message-ID: <43755.c406058962@nixpkgs.nixlore.dev>
In-Reply-To: <43755@nixpkgs.nixlore.dev>
References: <43755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43755#issuecomment-406058962
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Re-importing nixpkgs is very ugly, and all the user overlays will be lost inside of the reimport, not to mention system and configuration settings.

Yeah that's what I feared. I wish it was as easy as it is with the python package set.

> In this case, what is needed is a new scope.

Can you help me with that? Unfortunately it seems like that isn't documented anywhere. I would need a scope that has all of the regular nixpkgs, but with some overrides. All the scopes I'm aware of only have new packages, not the rest of nixpkgs.

> In order to make it possible to modify some of the Sage-specific overrides

That's probably overkill. At best there shouldn't be any sage specific overrides at all, whenever possible I try to backport compatibility patches instead.
