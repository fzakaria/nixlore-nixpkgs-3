From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig: Enable color emoji as a fallback
Date: Sat, 08 Aug 2020 17:02:49 +0000
Message-ID: <86601.c670951096@nixpkgs.nixlore.dev>
In-Reply-To: <86601@nixpkgs.nixlore.dev>
References: <86601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86601#issuecomment-670951096
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fontconfig configurations broke recently due to fontconfig being bumped from 2.12 to 2.13. Can't tell you exactly why, but I know that's the root cause.

I'd imagine this cannot be used in h-m config so simply because the system-wide option is affected by the rest of `/etc/fonts/conf.d` -- the `local.conf` that the aforementioned NixOS option creates is loaded by `51-local.conf`. I don't know exactly how fontconfig uses `conf.d` and the file prefixes in there, but I imagine it's an ordering of sorts. Maybe if you were to copy `/etc/fonts/conf.d` to `~/.config/fontconfig/conf.d`, as well as both `fonts.conf` and `local.conf`, the result will be the same (properly rendered emoji)? I don't have the time to test this (and I'm fine with configuring this system-wide) so it's up to any interested parties to go from there.
