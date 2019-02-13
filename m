From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Wed, 13 Feb 2019 01:18:20 +0000
Message-ID: <17126.c463013968@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-463013968
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `command-not-found` handler, as it is, cannot have unfree software in it because it would imply the hydra build farm would need to build said software to list the binaries available. Same for `nix-index` or related friends; basically any introspection *into* the built package is probably out of the question with how things are for unfree.

As far as not introspecting too far, meaning only listing what is known into the Nixpkgs repository, [it is possible to list unfree software, meaning it could be possible to list it on the website.](https://github.com/NixOS/nixos-homepage/pull/209)

Maybe a middle ground could be reached, where a list of available binaries names (`bin/*`) is added into `meta.bin`, allowing `command-not-found` to be made aware of unfree software. It is *technically possible* to help make the situation better.

Though, this said, it probably wouldn't happen without the `allowUnfree` opt-in, if at all, unless [@edolstra's opinion](https://github.com/NixOS/nixos-homepage/pull/120#issuecomment-268485650) has changed, and other contributors have no similar moral objection.

As for my opinion, I'm definitely torn over the issue, the pragmatic in me says: "list the software already", the idealist in me says: "eww proprietary and unfree software", which is probably why I would implement it behind a checkbox or a boolean option, defaulting to unfree software being out of the system.

As this is a discussion about the *discoverability* of unfree software, let's not steer into "enableUnfree by default", and think of ways to help the UX while still holding on to our convictions.

N.B. This is all my personal opinion.
