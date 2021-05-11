From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamPlay Compatibility Tools: Proton-GE, Boxtron, Roberta, Luxtorpeda
Date: Tue, 11 May 2021 21:16:47 +0000
Message-ID: <73323.c839178335@nixpkgs.nixlore.dev>
In-Reply-To: <73323@nixpkgs.nixlore.dev>
References: <73323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73323#issuecomment-839178335
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think steam hard-codes the global compatibility tool search paths to `/usr/share/steam/compatibilitytools.d` & `/usr/local/share/steam/compatibilitytools.d`, but also allows configuration with `STEAM_EXTRA_COMPAT_TOOLS_PATHS`:  https://github.com/ValveSoftware/steam-for-linux/issues/6310#issuecomment-511630263.

If steam doesn't follow the [XDG Base Directory specification](https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html) (which seems very likely), then we will have to emulate it through a wrapper that defines `STEAM_EXTRA_COMPAT_TOOLS_PATHS`. Without this, steam won't pick up Nix-installed compatibility tools.

This would also need to be patched in `protontricks`: https://github.com/Matoking/protontricks/blob/1.5.1/src/protontricks/steam.py#L625-L641
