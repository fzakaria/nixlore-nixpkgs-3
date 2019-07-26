From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_netsurf:_3.5_=E2=86=92_3.9?=
Date: Fri, 26 Jul 2019 02:23:00 +0000
Message-ID: <65360.c515283366@nixpkgs.nixlore.dev>
In-Reply-To: <65360@nixpkgs.nixlore.dev>
References: <65360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65360#issuecomment-515283366
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this PR does work for building the gtk version of netsurf, the framebuffer version does not render pages for me.

I have made some changes over [here](https://github.com/S-NA/nixpkgs/tree/updates/netsurf-3.9) to this PR which simplify (or maybe overly abstract*) the expression. I tested uilib = {gtk,gtk3,framebuffer} and all work for me.

It would be nice if you could test it too, if you want to test the framebuffer version build netsurf.browser without overriding and then run `xterm -ti 340 -e "SDL_VIDEODRIVER=sixel ./result/bin/netsurf-fb"`

Which brings me to the resulting binaries have the suffix {fb,gtk,gtk3}. It seems like other distributions  symlink `netsurf` to the corresponding hyphenated binary. However, I am not sure if this is really a wanted thing since it causes a collision when installing the framebuffer and gtk version at the same time. 

@samueldr do you want to incorporate my changes into this PR or prefer I make a PR after this gets merged?

\* It would be nice to eventually make `*Support` options which correspond to `Makefile.conf` options.
