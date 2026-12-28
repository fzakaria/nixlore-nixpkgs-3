From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Discord's move from Electron to Rust (Discord Phoenix)
Date: Mon, 28 Dec 2026 10:10:22 +0000
Message-ID: <583381.c8146815457@nixpkgs.nixlore.dev>
In-Reply-To: <583381@nixpkgs.nixlore.dev>
References: <583381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583381#issuecomment-8146815457
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this one's on me, so I'll go ahead with the plan above: move the Electron client to `pkgs.discord-electron{,-ptb,-canary,-development}` and make the existing `pkgs.discord{,-*}` attrs aliases for their corresponding Electron packages for now, `pkgs.discord-phoenix{,-*}` will stay as is

That keeps existing configs working and gives users who rely on Electron-only mods an explicit attr to switch to before we point the aliases at Phoenix, once it becomes upstream's default

I made PR for it: https://github.com/NixOS/nixpkgs/pull/608133
