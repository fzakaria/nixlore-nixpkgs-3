From: "nocoolnametom" <nocoolnametom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [WIP] znc: more flexible module
Date: Tue, 05 Jun 2018 18:18:31 +0000
Message-ID: <41467.c394809942@nixpkgs.nixlore.dev>
In-Reply-To: <41467@nixpkgs.nixlore.dev>
References: <41467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41467#issuecomment-394809942
X-GitHub-Login: nocoolnametom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the Bitlbee thing sucks and I am embarrassed that it will forever stand in this repo's history as my first change to Nixpkgs.  I didn't really understand Nix-language and that was my workaround for how to implement a channel that doesn't begin with a hash into the generated ZNC confs.

Would it make more sense to do something more along these lines, and just make it that channels that start with an ampersand don't get a leading hash? (Or should we be enforcing the leading hash at all? Maybe leave that to the user to add to their configuration options explicitly?)

```nix
#nixos/modules/services/networking/znc/opts.nix:255
Chan = listToAttrs (map (n: nameValuePair ((if lib.hasPrefix "&" n then "" else "#") + n) {}) net.channels);
```

That's a breaking change, however, so I'm not sure that's the right way to go, either.  I like the backward compatibility in your changes so it allows people to upgrade nicely.  Fixing/Removing the Bitlbee flag is probably something that should wait until later.
