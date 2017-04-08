From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Sat, 08 Apr 2017 11:08:47 +0000
Message-ID: <24711.c292711118@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-292711118
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ideal case (which I have half of the kernel/Xorg version
combinations) is:

no proprietary drivers
nouveau enabled and loaded as a kernel driver
intel kernel driver enabled and loaded
modesetting + nouveau used as Xorg drivers
DRI3 vs DRI2 — needs experimenting…
`xrandr --listproviders` shows both video cards
`xrandr -q` lists all the outputs and their states

Also, with `export DRI_PRIME=1` tools that check the renderer status
report nouveau.
