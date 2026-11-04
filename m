From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Discord's move from Electron to Rust (Discord Phoenix)
Date: Wed, 04 Nov 2026 23:33:06 +0000
Message-ID: <583381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583381
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104233306.0NXm8KdTAZ7LilUXUbOw724_jbo2WNOKCyaZO2xlzZg@z>

Discord's CTO and co-founder, Stanislav Vishnevskiy, confirmed that the desktop client is moving from Electron to Rust with GPUI ([account free mirror](https://teapawt.net/svishnevskiy/status/2118081920194203799), [Twitter](https://x.com/svishnevskiy/status/2118081920194203799), [screenshot](https://pbs.twimg.com/media/HWTt_8BaIAAeM1m.png?name=orig)).

As of December 10, 2026, Discord Phoenix is out in early access for Nitro subscribers on Linux, macOS, and Windows ([Help Center](https://support.discord.com/hc/en-us/articles/45653406599575-How-to-Try-Discord-Phoenix-with-Nitro-Early-Access), [Dec 14 patch notes](https://discord.com/blog/discord-patch-notes-december-14-2026)), with a public release planned. #600743 added `discord-phoenix{,-stable,-ptb,-canary,-development}` alongside the existing Electron client (`x86_64-linux`, `aarch64-darwin`, and `aarch64-linux` on `development`).

I've opened #608133 to move the Electron client to `pkgs.discord-electron{,-ptb,-canary,-development}` and make the existing `pkgs.discord{,-*}` attrs aliases for the corresponding Electron packages. Existing configs will keep using Electron for now, and the Phoenix attrs are unchanged.

Before switching the aliases, we'll add an eval warning pointing users who rely on Electron-only overrides to `pkgs.discord-electron{,-*}`. Once Phoenix is Discord's default desktop client, we'll point `pkgs.discord{,-*}` at Phoenix and keep the Electron packages available until upstream drops the client.

This is a big change for [Vencord](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ve/vencord/package.nix), [Equicord](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/eq/equicord/package.nix), [OpenASAR](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/op/openasar/package.nix), and [Moonlight](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/mo/moonlight/package.nix). Their Electron injection and ASAR replacements won't carry over to Phoenix. The same goes for BetterDiscord tooling ([installer](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/be/betterdiscord-installer/package.nix), [betterdiscordctl](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/be/betterdiscordctl/package.nix)) and CSS injection through [discocss](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/di/discocss/package.nix). New mods for Phoenix are already being worked on, notably [Sunbird](https://github.com/sunbird-tools/sunbird) and [Equicord 2](https://github.com/Equicord/Equicord-2).

[Vesktop](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ve/vesktop/package.nix), [Equibop](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/eq/equibop/package.nix), [Legcord](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/le/legcord/package.nix), [Goofcord](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/go/goofcord/package.nix), and [WebCord](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/we/webcord/package.nix) run their own Electron apps, and [Dorion](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/do/dorion/package.nix) uses Tauri. They _should_ remain largely unaffected as long as the web client and the APIs they rely on stay compatible.

Tracking:
- [x] #600743 (`discord-phoenix{,-stable,-ptb,-canary,-development}`)
- [x] Decide the migration plan for `pkgs.discord{,-*}`
- [ ] Move Electron to `pkgs.discord-electron{,-*}` and alias `pkgs.discord{,-*}` to it
- [ ] Add an eval warning before switching `pkgs.discord{,-*}` to Phoenix
- [ ] Point `pkgs.discord{,-*}` at Phoenix once it's the upstream default
- [ ] Package [Sunbird](https://github.com/sunbird-tools/sunbird)
- [ ] Package [Equicord 2](https://github.com/Equicord/Equicord-2)
- [ ] Handle deprecation/cleanup of Electron only mods when Discord drops the Electron client

Related packages and maintainers
- `discord-phoenix{,-stable,-ptb,-canary,-development}` (in #600743): @4evy
- [`discord`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/di/discord/package.nix), [`discord-ptb`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/di/discord-ptb/package.nix), [`discord-canary`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/di/discord-canary/package.nix), [`discord-development`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/di/discord-development/package.nix): @Artturin @4evy @Infinidoge @jopejoe1 @Scrumplex @sophiebsw
- [`openasar`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/op/openasar/package.nix): @Scrumplex @jopejoe1
- [`vencord`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ve/vencord/package.nix), [`vencord-web-extension`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L6069): @4evy @Gliczy @NotAShelf @Scrumplex @ryand56
- [`equicord`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/eq/equicord/package.nix): @NotAShelf
- [`moonlight`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/mo/moonlight/package.nix): @isabelroses
- [`discocss`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/di/discocss/package.nix): @mlvzk
- [`betterdiscord-installer`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/be/betterdiscord-installer/package.nix): @chillcicada
- [`betterdiscordctl`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/be/betterdiscordctl/package.nix): no listed maintainer
- [`vesktop`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ve/vesktop/package.nix): @getchoo @Scrumplex @vgskye @pluiedev
- [`equibop`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/eq/equibop/package.nix): @NotAShelf @Rexcrazy804 @PerchunPak
- [`legcord`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/le/legcord/package.nix): @wrmilling @water-sucks @nyabinary
- [`goofcord`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/go/goofcord/package.nix): @nyabinary @MiniHarinn @Babakinha
- [`webcord`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/we/webcord/package.nix): @eclairevoyant @huantianad @NotAShelf
- [`webcord-vencord`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/we/webcord-vencord/package.nix): @FlafyDev @NotAShelf
- [`dorion`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/do/dorion/package.nix): @nyabinary @Aleksanaa @griffi-gh @getchoo
- [`shelter`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/sh/shelter/package.nix): @bandithedoge
- [`catppuccin-discord`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ca/catppuccin-discord/package.nix): @NotAShelf

Sorry for all the pings!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583381
