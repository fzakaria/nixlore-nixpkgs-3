From: "FireSpike0" <FireSpike0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Duplicate entries on systemsettings with Plasma 5.16 (19.09)
Date: Sat, 20 Jan 2024 12:08:45 +0000
Message-ID: <71023.c1902078405@nixpkgs.nixlore.dev>
In-Reply-To: <71023@nixpkgs.nixlore.dev>
References: <71023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71023#issuecomment-1902078405
X-GitHub-Login: FireSpike0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not very familiar with the internals of Plasma, but if Plasma uses `$XDG_DATA_DIRS` as its search path, then the duplicate search path hypothesis is probably correct and also (partially) explains why Breeze is the only theme shown twice. On my OS, Breeze is contained in:
- `/run/current-system/sw/share/plasma/look-and-feel` containing `org.kde.breezedark.desktop  org.kde.breezetwilight.desktop  org.kde.breeze.desktop  org.kde.oxygen` (all as symlinks) and in
- `/nix/store/p0if46kwzmsc76xjf68jy7hm26b232cc-plasma-workspace-5.27.10/share/plasma/look-and-feel` containing `org.kde.breezedark.desktop  org.kde.breezetwilight.desktop  org.kde.breeze.desktop` (all as bare directories)

As seen in the list above, Oxygen only shows up once, while Breeze shows up twice. Both paths are contained in my `$XDG_DATA_DIRS` variable each without the `/plasma/look-and-feel` subpath.
I'm not familiar enough with Nix to fix or debug this further, but I guess this could be problem.
