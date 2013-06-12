From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to (cross-)compile wxMSW
Date: Wed, 12 Jun 2013 12:40:38 +0000
Message-ID: <612.c19322761@nixpkgs.nixlore.dev>
In-Reply-To: <612@nixpkgs.nixlore.dev>
References: <612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/612#issuecomment-19322761
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Jun 12, 2013 at 05:21:43AM -0700, surr wrote:

> I found an answer so issue may be closed.
>
> ```
>       # XXX: We have troubles cross-compiling libstdc++ on MinGW (see
>       # <http://hydra.nixos.org/build/4268232>), so don't even try.
>       langCC = (crossSystem == null
>                 || crossSystem.config != "i686-pc-mingw32");
> ```
I think it once worked. :)
http://hydra.nixos.org/job/nixpkgs/cross-trunk/crossMingw32.windows.wxMSW.hostDrv
