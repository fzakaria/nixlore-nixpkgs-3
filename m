From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: switch the package installation prefix from `nixos.` to `nixpkgs.`
Date: Fri, 16 Nov 2018 01:27:40 +0000
Message-ID: <50427.c439250249@nixpkgs.nixlore.dev>
In-Reply-To: <50427@nixpkgs.nixlore.dev>
References: <50427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50427#issuecomment-439250249
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not voicing opinions yet for or against anything just laying out there some things I initially thought about.

* * *

I first wanted to point out the introductory paragraph, quickly read, reads like you're saying "nixos-unstable gets stuck, so let's use nixpkgs-unstable instead" **which I think is not what you're saying**. It might be a good idea to increase specificity there and say that you want to rename the installed channel's name, and not change the default selected channel.

* * *

The `nix-channel` manual says this about `--add`:

>`--add` `url` `[name]`
>Adds a channel named name with URL url to the list of subscribed channels. If name is omitted, it defaults to the last component of url, with the suffixes -stable or -unstable removed.

It will make the defaults for unstable kinda go against the grain of how `nix-channel` operates. Don't know if in reality it is an issue or not.

* * *

I'm curious: what is the status of this PR with regards to backwards compatibility? Any notes and ideas?

Things I see:

 * `nixos-rebuilds --upgrade`
 * `command-not-found`
 * `nix.nixPath` option

Anything else I would have missed?
