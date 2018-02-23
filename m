From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newbie help/documentation: what to do when switching to the unstable channel in nixos?
Date: Fri, 23 Feb 2018 23:50:50 +0000
Message-ID: <35411.c368172579@nixpkgs.nixlore.dev>
In-Reply-To: <35411@nixpkgs.nixlore.dev>
References: <35411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35411#issuecomment-368172579
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, so there is no way around using nix-channel (except the rebuild-twice solution you mention) except a local git repo, which honestly sounds reasonable to me.

Well, you can also set the `NIX_PATH` ad-hoc, using `-I` flags, so you could have completely declarative system configuration with channel commit stored in a script and using that script exclusively:

```
#!/bin/sh

# Go to https://howoldis.herokuapp.com/ for obtaining a fresh commit in a channel
HASH="c2fbd472a4ebaae739257a3df93aef25f19dd04f"
nixos-rebuild -I nixos-config=configuration.nix -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/$HASH.tar.gz "$@"
```

Then you would call `sudo ./nixos-rebuild switch`. Updating a channel would mean changing the hash. Then you would not need `nix-channel` at all.

> However, searching through the current manual I can't find your quote :frowning: 

It is in `man configuration.nix` (https://nixos.org/nixos/manual/options.html).

> Regardless, can that information be placed more front-and-center in upgrading?

I do not see `stateVersion` in the manual so I would keep the description to options chapter. Maybe add something like the following to the generated `configuration.nix`:

> For more informations about the options listed below, see  `man configuration.nix` or https://nixos.org/nixos/manual/options.html
