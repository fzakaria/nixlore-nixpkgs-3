From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] display/desktop managers: change enable to enums
Date: Fri, 06 May 2016 06:08:20 +0000
Message-ID: <15096.c217355151@nixpkgs.nixlore.dev>
In-Reply-To: <15096@nixpkgs.nixlore.dev>
References: <15096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15096#issuecomment-217355151
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Thanks for the feedback, that was something I was unaware of.
As there seem to be some interest in this, I will work on a real implementation.

For desktop managers, making the option type `types.nullOr (types.listOf (types.enum [ "enlightenment" "gnome3" "kde4" "kde5" "kodi" "xfce" "xterm" ]))` could solve the problem.

So the configuration would become something like:

```
services.xserver.desktopManager.enable = [ "kde4" "xfce" ];
```
