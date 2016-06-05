From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Found workaround] Steam broken with radeon foss drivers on unstable (16.03pre71289.7ae05ed)
Date: Sun, 05 Jun 2016 21:43:31 +0000
Message-ID: <10950.c223839646@nixpkgs.nixlore.dev>
In-Reply-To: <10950@nixpkgs.nixlore.dev>
References: <10950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10950#issuecomment-223839646
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already resolved the issue with @abbradar should have said something about that, sorry. We are keeping this thread open because this is a recurring error that comes back due to different upgrades or changes of the system and we need to resolve it again.

On June 5, 2016 11:38:13 PM GMT+02:00, mirh notifications@github.com wrote:

> What does `LIBGL_DEBUG=verbose steam`
> say[?](https://bbs.archlinux.org/viewtopic.php?id=193802#p1503924)
> In my case it complains about
> 
> libGL: dlopen /usr/lib32/xorg/modules/dri/r600_dri.so failed
> (/home/user/.local/share/Steam/ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libstdc++.so.6:
> version `CXXABI_1.3.8' not found (required by
> /usr/lib32/xorg/modules/dri/r600_dri.so))
> which basically resolves down to [this
> problem](http://stackoverflow.com/questions/23494103/version-cxxabi-1-3-8-not-found-required-by).
> Normally you would be able to override this kind of error with
> LD_LIBRARY_PATH variable as you say above, but steam.sh (line 702)
> overrides.. any previous override. So you are back to start. 
> 
> Editing the start script or deleting libs from steam folder seemed
> unorthodox. 
> So (once taken into account of
> [another](https://manerosss.wordpress.com/2016/05/16/how-to-fix-steam-not-running-with-open-source-drivers-on-arch-linux/)
> error) I fixed it with `export
> LD_PRELOAD=/usr/lib32/libstdc++.so.6:/usr/lib32/libgpg-error.so.0`
> 
> p.s: adjust paths for Nix, should mine from Arch not compute :s
> 
> ---
> 
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/10950#issuecomment-223839348
