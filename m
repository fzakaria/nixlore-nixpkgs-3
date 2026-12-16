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

Putting my thoughts on the `pkgs.discord{,-ptb,-canary,-development}` transition here so we can keep #600743 focused

Once #600743 is merged, I'm thinking of opening a follow up PR to move the Electron client to `discord-electron{,-ptb,-canary,-development}` and make `pkgs.discord{,-*}` aliases pointing to it, while leaving `discord-phoenix{,-*}` as is for now. That way anyone who wants to stay on the Electron build (especially people using `withVencord`, `withEquicord`, `withMoonlight`, `withOpenASAR`, etc.) has an attribute they can switch to ahead of time

Before we actually switch `pkgs.discord{,-*}` over to Phoenix, we'd add an eval warning letting people know about the upcoming change and pointing them to `discord-electron` if they want to stay on Electron. Then, once Discord officially makes Phoenix the main download for everyone, we switch `pkgs.discord{,-*}` to Phoenix and keep `discord-electron` around until upstream drops it (likely sometime in 2027)

A few things I'm still unsure about and would love some input on:

- I'm leaning towards `discord electron` over `discord-legacy` since it makes it clear which client it is regardless of how long upstream maintains it, though open to other names
- Once Phoenix becomes the default, whether to move it into `pkgs/by-name/di/discord` (and alias `discord-phoenix` to `discord`) or keep it at `discord-phoenix` and just point the `pkgs.discord` alias at it
- How best to handle Electron only overrides (`withVencord`, `withOpenASAR`, `withTTS`, `enableAutoscroll`, etc.) when `pkgs.discord` switches over so existing configs fail with a clear message instead of a generic override error
