From: "yacinehmito" <yacinehmito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Sun, 13 Dec 2015 17:13:16 +0000
Message-ID: <5071.c164278041@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-164278041
X-GitHub-Login: yacinehmito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a Nixos module that exposes `services.xserver` in order to configure the graphic stack to our liking, i. e. which window manager to use, which keyboard layout, which display manager etc. That's what I (perhaps wrongly) called the API.

There is no such thing for wayland. We could turn currently available window managers and desktop environements into services for wayland, provide options to compile widget toolkits with wayland support, set keyboard layouts, enable/disable Xwayland support and whatnot.

I'd like to know if some work has started in this direction or if someone thought about it already. I'm ready to work on it as soon as someone provides clear guidelines, because backward compatibility must be assured for this "API".

The main challenge is the way it may conflict with the already available X11 options, particularly regarding display managers which are currently mandatory to enable the graphic stack on Nixos.

EDIT: By the way, I ask because I packaged the [sway](https://github.com/SirCmpwn/sway) window manager but I'm not willing to submit a PR until there's a proper way to configure it.
