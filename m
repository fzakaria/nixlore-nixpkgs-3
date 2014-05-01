From: "klao" <klao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Thu, 01 May 2014 11:19:21 +0000
Message-ID: <2447.c41900741@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-41900741
X-GitHub-Login: klao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please, see the thread that I started about this on nix-dev.

The issue comes up if you set `$TZ` to anything (say `Europe/London` or `America/New_York`). Then libc has to look up the appropriate file in its "zonedir", which on traditional linux systems is `/usr/share/zoneinfo` and can be overriden with `$TZDIR`.

As I mentioned in the nix-dev thread, many more people set `$TZ` than even know about `$TZDIR`. For example, I routinely set `$TZ` in script to get consistent behavior across machines.

And though NixOS normally sets up TZDIR on login, it forgets to set it for cron scripts, which causes them to fail (or worse, produce wrong results), so you have to check if you are running on NixOS and set it up yourself.

Of course, this can be fixed specifically for cron, but I think, this really goes against Nix philosophy: leaving this as an implicit dependency...
