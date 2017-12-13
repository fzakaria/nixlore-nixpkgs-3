From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] [WIP] oslo-config: 4.13.2 -> 5.1.0
Date: Wed, 13 Dec 2017 15:58:22 +0000
Message-ID: <32602.c351434661@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602#issuecomment-351434661
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving `openstack` out may be a good idea, this looks like a never ending rabbit hole of (circular) dependencies.

What i could think of is using `pypi2nix` and just freeze all required applications (with tests disabled) and refreeze on each version change. 

Edit: i just remembered why i started this in first place, which is `sqlalchemy_migrate` which depends on some of this clusterfuck (`tempest-lib` that is)
