From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `steam`: Steam doesn't work with gamemode
Date: Sun, 20 Dec 2026 15:25:27 +0000
Message-ID: <389142.c7889324041@nixpkgs.nixlore.dev>
In-Reply-To: <389142@nixpkgs.nixlore.dev>
References: <389142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389142#issuecomment-7889324041
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any progress on this?

Can you try the linked PR?

This should print the error:

`NIXPKGS_ALLOW_UNFREE=1 nix run --impure nixpkgs#steam-run -- $(nix build --no-link --print-out-paths nixpkgs#gamemode.out)/bin/gamemoderun ~/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper/run -- grep -om1 'libgamemode\.so.*' /proc/self/maps 2>&1 | grep gamemode`

This shouldn't:

`NIXPKGS_ALLOW_UNFREE=1 nix run --impure nixpkgs#steam-run -- $(nix build --no-link --print-out-paths github:keenanweaver/nixpkgs/gamemode-dlopen-rpath#gamemode.out)/bin/gamemoderun ~/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper/run -- grep -om1 'libgamemode\.so.*' /proc/self/maps 2>&1 | grep gamemode`

GameMode runs regardless, I think the issue is just messy output.
