From: "azdle" <azdle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: 1.3.52 -> 4.1.9 and refactor
Date: Mon, 02 Apr 2018 22:45:38 +0000
Message-ID: <34194.c378070118@nixpkgs.nixlore.dev>
In-Reply-To: <34194@nixpkgs.nixlore.dev>
References: <34194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34194#issuecomment-378070118
X-GitHub-Login: azdle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dang, that did it. You rock.

I ran:

```
xrandr --setprovideroutputsource 2 0
xrandr --setprovideroutputsource 3 0
```
and both of my external displays then showed up in gnome's "displays" settings pane as turned off. Turned each one and they're both working now.

It's somehow making firefox really laggy (multiple seconds of lag) and the whole UI goes laggy when I close the lid, but this is a whole lot closer than I've gotten before and this is something that should be much more googleable.

Again, thanks, so much.

Edit: resetting `layers.acceleration.force-enabled` back to false fixed the lag issue in firefox.
