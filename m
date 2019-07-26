From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] foliate: init at 1.5.3
Date: Fri, 26 Jul 2019 04:48:44 +0000
Message-ID: <64536.c515307442@nixpkgs.nixlore.dev>
In-Reply-To: <64536@nixpkgs.nixlore.dev>
References: <64536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64536#issuecomment-515307442
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you @worldofpeace, I got those deps from looking at meson files that were checking for them optionally.... but not seeing them now, so maybe goofed on which repo I was looking at or something :3.

I can't lie that I've done that very often. I quickly realize I probably should close the other 50 tabs :smile: 

> Anyway, outstanding issues / unresolved issues AFAIK:

It appears you accidentally removed `gdk_pixbuf` in https://github.com/NixOS/nixpkgs/pull/64536/commits/3be211e73e3891b6858bb7924fcc7c2984f11f9c.

> package/wrap the python bits that appear to be useful for interacting with Kindle formats?

This is how they use it 
* https://github.com/johnfactotum/foliate/blob/0eb90a6bddf7452466d0a856da01d8da4f2e77d9/src/main.js#L1799

I think I may have tried this and wasn't a way for `wrapPython` to work for it. (not in site-packages)

>  wrap or patch in path for espeak(-ng)

I think it wants those optional programs like `dict` etc. in $PATH
* https://github.com/johnfactotum/foliate/blob/0eb90a6bddf7452466d0a856da01d8da4f2e77d9/src/main.js#L231

Case of preference to use hardcode patch or a wrapper.
