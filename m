From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xpra: fails to attach on KDE Plasma
Date: Fri, 22 May 2020 06:45:36 +0000
Message-ID: <88035.c632520211@nixpkgs.nixlore.dev>
In-Reply-To: <88035@nixpkgs.nixlore.dev>
References: <88035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88035#issuecomment-632520211
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bumped xpra to 4.0.1 in a PR, so that should apply cleanly (I can do that in a bit). 

I'm still concerned about what's going on with XDG. It seems all that is necessary to "fix" the problem is to override the XDG_DATA_DIRS

```
export XDG_DATA_DIRS=/home/mjlbach/.local/share/flatpak/exports/share:/var/lib/flatpak/exports/share:/home/mjlbach/.nix-profile/share:/etc/profiles/per-user/mjlbach/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
```

I'm contemplating just bisecting the envvars to see what is causing the issue... It would be great if it's an upstream problem, but I wonder if something about nix is exposing that.
