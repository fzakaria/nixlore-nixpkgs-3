From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plamashell does not load correctly [latest 17.03]
Date: Tue, 25 Apr 2017 14:10:56 +0000
Message-ID: <25087.c297042542@nixpkgs.nixlore.dev>
In-Reply-To: <25087@nixpkgs.nixlore.dev>
References: <25087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25087#issuecomment-297042542
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if this is the intended behaviour or if it is a failure of isolating plasmashell from other packages.

It's both. ☹️ If Plasma were completely isolated from the environment, then you wouldn't be able to install new Plasmoids or KCMs, i.e. neither `kde-gtk-config` or `kdeconnect` would be very useful. On the other hand, if even one package gets installed with the wrong Qt version, it will poison Plasma.
