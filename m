From: "zookatron" <zookatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-workbench: 8.0.14 -> 8.0.15
Date: Tue, 09 Apr 2019 23:54:48 +0000
Message-ID: <57328.c481482148@nixpkgs.nixlore.dev>
In-Reply-To: <57328@nixpkgs.nixlore.dev>
References: <57328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57328#issuecomment-481482148
X-GitHub-Login: zookatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar 

> I would expect KWallet to provide this interface but for some reason it does not?

Yeah, doing a bit more research into this it seems like a common problem people are having with KDE, apparently both kwallet and ksecretsservice which was supposed to replace kwallet are not really maintained very much and are out of date with modern standards like the freedesktop.org secrets spec. :frowning_face: 

> Yeah, this is a common issue (especially with dconf). Unfortunately there is currently no such mechanism. I would like something like described in [#52777 (comment)](https://github.com/NixOS/nixpkgs/issues/52777#issuecomment-449866799)

Thanks for the info, I like your suggestion for being able to specify system dependencies.

> That is a problem with icon theme, not GTK theme. There is currently not a consensus how to best solve this (see discussion in [#43150 (comment)](https://github.com/NixOS/nixpkgs/pull/43150#issuecomment-450056204) for details). Installing `gnome3.adwaita-icon-theme` should work.

Thanks for pointing that out, that helped me a get a bit further with my research into this. After digging into this a bit more I realized that my problem was that I didn't have a `${XDG_CONFIG_HOME}/gtk-3.0/settings.ini` file to set the GTK icon theme to Breeze instead of the default of Adwaita. After getting that set up it finds the Breeze icons just fine! Still though it's not entirely clear to me why my home directory was automatically populated with a `~/.gtkrc-2.0` file which sets the GTK icon themes for GTK2 applications, but not a `${XDG_CONFIG_HOME}/gtk-3.0/settings.ini` file to set the same icon theme for GTK3 applications. I guess this just must be a limitation of the version of KDE that is in NixOS.

To anyone finding this while searching this is what I added to my `${XDG_CONFIG_HOME}/gtk-3.0/settings.ini` file to get this working:
```
[Settings]
gtk-icon-theme-name = breeze
gtk-theme-name = breeze
```
