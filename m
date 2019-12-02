From: "puzzelpunk" <puzzelpunk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XFCE ignores choice of XMonad window manager on first attempt
Date: Mon, 02 Dec 2019 06:18:07 +0000
Message-ID: <18238.c560249755@nixpkgs.nixlore.dev>
In-Reply-To: <18238@nixpkgs.nixlore.dev>
References: <18238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18238#issuecomment-560249755
X-GitHub-Login: puzzelpunk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the same issue but instead using bspwm instead of xmonad.

On nixos-unstable channel

**Edit**: I was able to make the issue disappear (not sure if this is technically a fix) by removing my user and recreating it. Fix also works on nixos 19.09 stable channel.

The thing that lead me to removing the user and readding it was that I created a new test user and the problem disappeared.

One other thing i tried that was somewhat useful to troubleshooting was that I removed all over window managers / DEs except BSPWM and then was able to login with BSPWM. However, after adding the other window managers and DEs back in, it continued to default to BSPWM. This leads me to believe there is some sort of behavior where the first "loaded" window manager is the one that gets selected by default.
