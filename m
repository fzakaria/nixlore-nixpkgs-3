From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrum: 3.2.4 -> 3.3.2 plus new dependencies.
Date: Mon, 21 Jan 2019 14:42:12 +0000
Message-ID: <54417.c456096761@nixpkgs.nixlore.dev>
In-Reply-To: <54417@nixpkgs.nixlore.dev>
References: <54417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54417#issuecomment-456096761
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda 

> From https://github.com/romis2012/aiohttp-socks:
> 
> > Python >= 3.5.3
> 
> From https://github.com/kyuupichan/aiorpcX:
> 
> > Python (>= 3.6)

Do you want `disabled = pythonOlder "3.5.3"/"3.6"` on the new aio* derivations?

> The descriptions, attribute names and `pname`s need to be changed

Do you mean meta.description? That's there. What's "attribute names"? pnames need to be changed to what? They seem to fall in-line with what's already there. Do you mean the name/pname switch electrum? Why do you ask me to do that for electrum? It's already there, and breaks with the rule of "Don't ask for random unrelated clean-ups in PR".

> `meta.maintainers` is missing.

Not going to add myself as maintainer.  I apologize to add to the prior art of 1000 default.nix files under python-modules that has no maintainer.

> Should this version be backported or is our current stable version fine (i.e. it does not break with other clients of the network)?

 @Mic92 No backport required, imho. 3.2.4 addresses the security issues that 3.3.2 addresses as well.
