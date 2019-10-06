From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/theming: init
Date: Sun, 06 Oct 2019 15:01:29 +0000
Message-ID: <70276.c538755483@nixpkgs.nixlore.dev>
In-Reply-To: <70276@nixpkgs.nixlore.dev>
References: <70276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70276#issuecomment-538755483
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > install an icon theme
>
> And widget style with color scheme what's more important.

That particular comment was gtk related since there's been a running discussion on how to handle this issue.

I'll try to link some of that discussion here for reference
* https://github.com/NixOS/nixpkgs/pull/43150#issuecomment-450060363
* #68552

And I guess the documentation that came out of those discussions, and any recent reports on issues with icon themes.

> >I think it might be easier to extend the existing qt5 module to support those other settings, and then after this qt4
>
> Why not hold both into qt.nix? There will be too few qt4 settings.

Oops, sorry if that came off confusing.
I was thinking of it as a breakdown of changes for one PR.
So like
```
Extend qt5 theming support
Rename to qt
Support theming qt4
```

> I can do this through separate PR. Actually I think that what most need from this feature. Not to customize everything by own, but choose from default themes. Few people have pure Qt or pure Gtk stack, most have mixed stack of programs, in that case there is no unified look by default.

Exactly it's preferential. Though I totally wouldn't be opposed to having nice unified defaults, it's just we really lack a way to determine if something is a "desktop" in nixos to make those kind of decisions.
Though if we provide all the "knobs" to turn to have that it shouldn't be a problem.
