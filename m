From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Discord's move from Electron to Rust (Discord Phoenix)
Date: Wed, 16 Dec 2026 13:49:04 +0000
Message-ID: <583381.c7772902504@nixpkgs.nixlore.dev>
In-Reply-To: <583381@nixpkgs.nixlore.dev>
References: <583381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583381#issuecomment-7772902504
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216134904.kLVH_YweopDuZ5B7wc0Jqm4Ww8O_UmBzxRvNYmOpV-4@z>

Re-opening this issue _(and updated the OP)_ now that Discord Phoenix is _mostly_ out to the general public 

it's currently rolled out via Nitro Early Access on Linux, macOS, and Windows ([Help Center](https://support.discord.com/hc/en-us/articles/45653406599575-How-to-Try-Discord-Phoenix-with-Nitro-Early-Access)), with a full public rollout planned after early access.

I've opened #600743 to package `discord-phoenix{,-stable,-ptb,-canary,-development}` alongside the existing Electron client for now.

AFAIK there's two Phoenix native client mods:

- **[Sunbird](https://github.com/sunbird-tools/sunbird)** a client mod and plugin platform for Discord Phoenix _(akin to Vencord/Equicord, using Rust/WASM and JS plugins without patching Discord's files on desktop)_. I plan on packaging this once #600743 is merged.
- **[Equicord 2](https://github.com/Equicord/Equicord-2)** Equicord's rewrite for Discord Phoenix, I also plan on packaging this (once upstream thinks it's ready)

@NotAShelf Since you currently maintain `equicord`, would you be willing to help maintain Equicord 2 as well once it's packaged?

And if anyone else is interested in co-maintaining **Discord Phoenix**, **Sunbird**, and/or **Equicord 2**, please chime in here _(or on #600743 for `discord-phoenix`)_

Also happy to hear thoughts on how we should eventually transition `pkgs.discord{,-ptb,-canary,-development}` once Phoenix becomes Discord's default client for everyone _(e.g., moving Phoenix to `pkgs.discord{,-*}` and keeping the Electron build under a separate attribute/alias while upstream still supports it)_
