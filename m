From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfs: make swarmAddress configurable
Date: Sun, 26 Nov 2017 06:39:08 +0000
Message-ID: <32056.c346988195@nixpkgs.nixlore.dev>
In-Reply-To: <32056@nixpkgs.nixlore.dev>
References: <32056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32056#issuecomment-346988195
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remember you can do this too:

     services.ipfs.extraConfig.Addresses.Swarm = [ "/ip4/0.0.0.0/tcp/4001" "/ip6/::/tcp/4001" ];

It seems reasonable to have this default, however, since the nixos module has no way of getting the daemon to reset options when the user removes an explicit option from configuration.nix. Incidentally, some config needs special handling, since it can't be set without re-initializing the leveldb, etc.

I don't like the idea of having to duplicate every default setting into a `mkOption`, but I guess there's no other way until the ipfs devs make the daemon's config less stateful. I would prefer they move this type of runtime config into command-line args whose absence indicates that defaults should be used. Perhaps we should file that upstream.
