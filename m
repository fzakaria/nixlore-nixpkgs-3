From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kodi: use kodi fork of libdvdnav/libdvdread. Fix #24153 (dvd playback)
Date: Mon, 03 Apr 2017 20:10:01 +0000
Message-ID: <24571.c291259006@nixpkgs.nixlore.dev>
In-Reply-To: <24571@nixpkgs.nixlore.dev>
References: <24571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24571#issuecomment-291259006
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heh, that's what happens with master on my machine:
```
[ RUN      ] TestJobManager.AddJob
/nix/store/fibk8jc2iwswn1q1d7aw98pcw2l3lzjf-bash-4.4-p12/bin/bash: line 1: 31312 Segmentation fault      /tmp/nix-build-kodi-17.1.drv-0/xbmc-17.1-Krypton/$check_program
make: *** [Makefile:618: check] Error 139
builder for ‘/nix/store/wj1a5rahrn40d3s4bgi3s9ljhx0g4zx3-kodi-17.1.drv’ failed with exit code 2
error: build of ‘/nix/store/wj1a5rahrn40d3s4bgi3s9ljhx0g4zx3-kodi-17.1.drv’ failed
The invocation of "nix-build -A kodiPlugins.pvr-hts -A kodiPlain -A kodi /home/page/dev/nixpkgs" failed
```
So it built kodi but segfaults in a test. Can you test on master and see what do you get?
Also, would be nice if you can add a small comment making it clear that we're picking the forks cause otherwise dvd playback does not work.
