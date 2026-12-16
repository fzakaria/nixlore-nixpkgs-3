From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Discord's move from Electron to Rust (Discord Phoenix)
Date: Wed, 16 Dec 2026 18:58:54 +0000
Message-ID: <583381.c7782214981@nixpkgs.nixlore.dev>
In-Reply-To: <583381@nixpkgs.nixlore.dev>
References: <583381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583381#issuecomment-7782214981
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216185854.mGqXSQqRyMc_tgzMKFAHjt_3JSqch3NDXUZpt48VogE@z>

Moving the `pkgs.discord{,-ptb,-canary,-development}` transition discussion here to keep #600743 focused

Once #600743 is merged, I'm thinking of opening a follow up PR to move the Electron client to `discord-electron{,-ptb,-canary,-development}` and make `pkgs.discord{,-*}` aliases pointing to it, while leaving `discord-phoenix{,-*}` as is for now

That way anyone who wants to stay on the Electron build (especially people using `withVencord`, `withEquicord`, `withMoonlight`, `withOpenASAR`, etc.) has an attribute they can switch to ahead of time

Before switching `pkgs.discord{,-*}` to Phoenix, we'd add an eval warning pointing Electron users to `discord-electron`. Once Discord makes Phoenix the default download, we switch `pkgs.discord{,-*}` to Phoenix and keep `discord-electron` until upstream drops it

A few things I'd love input on:

- I'm leaning towards `discord-electron` over `discord-legacy` since it makes it clear which client it is regardless of how long upstream maintains it, though open to other names
- Once Phoenix is the default, whether to move it to `pkgs/by-name/di/discord` (and alias `discord-phoenix` to it) or keep `discord-phoenix` and alias `pkgs.discord` to it
- How to handle Electron only overrides (`withVencord`, `withOpenASAR`, `withTTS`, `enableAutoscroll`, etc.) when `pkgs.discord` switches over so existing configs fail with a clear message instead of a generic override error?
