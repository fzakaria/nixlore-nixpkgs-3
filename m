From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 4.4.0.r1 -> 5.6.1
Date: Wed, 04 Mar 2020 02:10:33 +0000
Message-ID: <81207.c594279496@nixpkgs.nixlore.dev>
In-Reply-To: <81207@nixpkgs.nixlore.dev>
References: <81207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81207#issuecomment-594279496
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > this lead me to believe some sort of config file has hardcoded paths to the old output.
> > As in, the config files point to the original output that generated ~/.config/ulauncher, which may have been garbage collected since then?
> 
> If so, that's a tricky. Do you recommend patching ulauncher in this PR to address the bug?

I'm not sure why they need an `icon` key at all. The best patch would be to find this icon recursing from `XDG_DATA_DIRS` using `GLib.get_system_data_dirs`, though that's a little complex given I don't know what the icons are/for. We can rely on this because it will be linked at `/run/current-system/sw/share`. 

The easiest thing would be to somehow make it always be `/run/current-system/sw/share/ulauncher/media`, similar to how one could expect that to be `/usr/share/ulauncher/media`. But we'd keep that patch forever.
