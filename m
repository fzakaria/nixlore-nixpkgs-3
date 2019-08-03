From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running `nixos-rebuild switch` twice can produce different results due to dependence on current system state
Date: Sat, 03 Aug 2019 16:36:05 +0000
Message-ID: <65803.c517937729@nixpkgs.nixlore.dev>
In-Reply-To: <65803@nixpkgs.nixlore.dev>
References: <65803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65803#issuecomment-517937729
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting things up in such a way that building your system config relies on the environment (NIX_PATH, nix-channel, etc) is certainly going to be fragile. This is hopefully one of the problems that [flakes](https://github.com/tweag/rfcs/blob/flakes/rfcs/0049-flakes.md) have set out to solve? I believe the usual advice is to [pin nixpkgs](https://nixos.wiki/wiki/FAQ/Pinning_Nixpkgs), which can be a pain to maintain but as far as I know is the best way to make things reasonably reproducible.

I suppose there's a balance here to weigh against overloading new users with unfamiliar concepts, being able to guide them to certain techniques while still offering more familiar workflows like nix-channel, nix-env, /etc config files, etc. without the cost of losing some of the advantages of nix? A large part of it is just improved tooling, like replacing nix-channel with something that's both easy to use and doesn't make a mess of things - either by making declarative configuration easier or having imperative tools that modify your declarations/config rather than directly affecting the environment.

(I don't even like the idea of keeping the config on the same system in /etc, my own approach to pinning is to use git to pin nixpkgs as a submodule, so that it can be tied to config changes and `git submodule update --remote` can be used to update it easily enough)

(also note: I'm sidestepping the topic of nix.conf because that topic's a bit more nuanced, though the *hope* is that any changes a typical user makes to that file won't meaningfully affect the output of any derivations)
