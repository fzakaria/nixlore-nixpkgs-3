From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: power management is not loaded in plasma 5
Date: Tue, 15 May 2018 00:58:30 +0000
Message-ID: <24563.c389008661@nixpkgs.nixlore.dev>
In-Reply-To: <24563@nixpkgs.nixlore.dev>
References: <24563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24563#issuecomment-389008661
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel, further to your comment:

> I wonder if this is due to their being started by D-Bus.

I have KDE running here with most of the services being systemd user services and some of those spawned by dbus (instead of having dbus run the binaries directly):

```
Unit kde.slice (/user.slice/user-1000.slice/user@1000.service/kde.slice):
├─xembedsniproxy.service
│ └─1716 /nix/store/w8ll8zid6x6rdfk9s59l7l79nz0q25ik-plasma-workspace-5.12.4-bin/bin/xembedsniproxy
├─dbus-org.kde.kdeconnect.service
│ └─2724 /nix/store/q9w1wxmxwhdmcha86s1zadj2anz8r7zr-kdeconnect-1.3.0/lib/libexec/kdeconnectd
├─baloo.service
│ └─6808 /nix/store/cn2j812lfzx6caihjwlpj6bda2g7r2g6-baloo-5.45.0-bin/bin/baloo_file
├─kgpg.service
│ └─2592 /nix/store/kvyaw19zi7y8myj1fkl39hraa0vi911s-kgpg-18.04.0/bin/kgpg
├─kwin.service
│ └─2562 /nix/store/lmc5hniprbncvf4p48z26krvcpnakr73-kwin-5.12.4-bin/bin/kwin_x11 --replace
├─plasmashell.service
│ └─6963 /nix/store/w8ll8zid6x6rdfk9s59l7l79nz0q25ik-plasma-workspace-5.12.4-bin/bin/plasmashell
└─powerdevil.service
  └─2573 /nix/store/psg1gm7lr1vsihx013k3bym1wk5in2r5-powerdevil-5.12.4/lib/libexec/org_kde_powerdevil
```

This isn't how upstream does it though so would you be willing to accept PRs going in that direction? That would make this issue moot.
