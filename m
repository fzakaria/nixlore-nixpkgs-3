From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamPlay Compatibility Tools: Proton-GE, Boxtron, Roberta, Luxtorpeda
Date: Thu, 01 Sep 2022 13:19:33 +0000
Message-ID: <73323.c1234272104@nixpkgs.nixlore.dev>
In-Reply-To: <73323@nixpkgs.nixlore.dev>
References: <73323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73323#issuecomment-1234272104
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know if this is possible, but it would be really cool if the NixOS Steam module could support this out of the box

Oh that would be neat, it definitely is possible! We could have it set `STEAM_EXTRA_COMPAT_TOOLS_PATHS`... or I was originally thinking of creating a wrapper around steam that would derive `STEAM_EXTRA_COMPAT_TOOLS_PATHS` using the [XDG Base Directory Specification](https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html).

That way, tools can be installed system-wide to `/run/current-system/sw/share/steam/compatibilitytools.d` (through `environment.systemPackages`) or configured at runtime with `XDG_DATA_DIRS`

Steam already looks for files in `~/.local/share/steam/compatibilitytools.d`, so we wouldn't need to include that in `STEAM_EXTRA_COMPAT_TOOLS_PATHS` (unless `XDG_DATA_HOME` is set).

(Just an idea though. I haven't actually used steam in almost a year, and probably wouldn't get around to doing this myself any time soon).
