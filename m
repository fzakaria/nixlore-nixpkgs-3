From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Streamline DPI settings
Date: Mon, 20 Dec 2021 12:35:58 +0000
Message-ID: <25892.c997886678@nixpkgs.nixlore.dev>
In-Reply-To: <25892@nixpkgs.nixlore.dev>
References: <25892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25892#issuecomment-997886678
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated from 21.05 and found that `fonts.fontconfig.dpi` was removed and that I leapfrogged over the deprecation warning:)
Somehow, `fonts.fontconfig.dpi` was the only option I found on my laptop to get a consistent dpi across all of gtk, qt, and lightdm system-wide on my laptop (without the need for a dozen of variables like GDK_SCALE or need for per-user Xresources). Using `services.xserver.dpi` instead gets the correct scale in e.g. `alacritty`, but scales things down in e.g. `firefox`.

Meanwhile, I also have `DisplaySize` set in `xrandrHeads`, but it doesn't help
