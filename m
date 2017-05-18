From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Streamline DPI settings
Date: Thu, 18 May 2017 15:17:24 +0000
Message-ID: <25892.c302435713@nixpkgs.nixlore.dev>
In-Reply-To: <25892@nixpkgs.nixlore.dev>
References: <25892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25892#issuecomment-302435713
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I expect something like:
```
listOfFonts :: [(DPI, FontName)]

snd (last (takeUntil (\(dpi, _) -> dpi > cfg.dpi) listOfFonts))
```

BTW while reading docs on `-dpi` option I discovered that it has the highest priority of all DPI settings -- i.e. it overrides DPI settings in `xorg.conf` and also overrides what the monitor says itself. Perhaps it's not a good idea to set it from `fonts.fontconfig.dpi` after all; instead let's advise to use it only when DPI is not detected properly.

I'm still going deeper in the rabbit hole of Linux DPI settings and want to write up a small overview when finished...
