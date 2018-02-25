From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanagerapplet doesn't find icons as user package
Date: Sun, 25 Feb 2018 13:45:48 +0000
Message-ID: <32730.c368310621@nixpkgs.nixlore.dev>
In-Reply-To: <32730@nixpkgs.nixlore.dev>
References: <32730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32730#issuecomment-368310621
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the same on my 17.09 and my unstable machine. It is a bit annoying :/ The dir in XDG_DATA_DIRS contains the NM specific icons for the `hicolor` theme.

When I observe the log for my network-manager-applet I can see:

> failed to load icon "nm-stage03-connecting03": Icon 'nm-stage03-connecting03' not present in theme Adwaita

Switching my theme configuratio to `hicolor` didn't help at all.

I ended up configuring the `home-manager` settings for `gtk` (`gtk.iconTheme = { package = pkgs.hicolor_icon_theme; name = "hicolor"; };`) and now the icons work for me...

That solution is probably not how it should be but maybe someone find this information helpful.
