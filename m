From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avahi: set service directory and refactor module
Date: Tue, 04 Jun 2019 05:03:27 +0000
Message-ID: <62153.c498522191@nixpkgs.nixlore.dev>
In-Reply-To: <62153@nixpkgs.nixlore.dev>
References: <62153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62153#issuecomment-498522191
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The avahi service does not manage any persistent state so it shouldn't really matter. Why are different uids a problem?

It isn't a problem per se, but currently we have this nice guarantee that the ids are all the same across systems which is no longer the case for no gain.

> Avahi does support running as non-root but the code still expects the hardcoded username to exist. That's why we can't switch to `DynamicUser`. Fixing avahi is out of scope for this PR though.

Fully agree.

> > a. avahi upstream provides a systemd unit file - we don't need our own service def (except for the activation)
> 
> The upstream systemd service unit is pretty basic and in that case I actually prefer defining the whole service in the NixOS module. When avahi will eventually support DynamicUser or other systemd shenanigans we have to touch our service definition anyway.

I think as a matter of principle, we should use upstream - we really don't gain anything by maintaining our own.
