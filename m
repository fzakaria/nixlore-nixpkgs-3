From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome3: add sound-theme-freedesktop
Date: Thu, 31 Oct 2019 18:23:47 +0000
Message-ID: <71416.c548507335@nixpkgs.nixlore.dev>
In-Reply-To: <71416@nixpkgs.nixlore.dev>
References: <71416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71416#issuecomment-548507335
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, seems to be the case:

```ShellSession
$ cat ~/.local/share/sounds/__custom/index.theme
[Sound Theme]
Name=Custom
Inherits=freedesktop
Directories=.
```

That should be enough justification to install it from the gnome module.

In the past, I just added it locally (https://github.com/NixOS/nixpkgs/commit/2be9f022012a499c941e3a044a70f90388cd946d) but it might make sense to handle sound themes just like icon themes. On the other hand, the freedesktop theme is probably the only one anyone will ever use, so the replaceability argument is not so strong.

In either case, GNOME Shell also [relies on some sound theme being present](https://gitlab.gnome.org/GNOME/gnome-shell/blob/8cb819926ad587b7643876a8fbdd30bb3d9fba61/js/ui/status/volume.js#L128).

I would go with installing it in gnome module with a comment about the custom alert theme. Adding it to `xdg.sounds` module on top of that probably would not do any harm.
