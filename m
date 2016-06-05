From: "mirh" <mirh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Found workaround] Steam broken with radeon foss drivers on unstable (16.03pre71289.7ae05ed)
Date: Sun, 05 Jun 2016 21:38:08 +0000
Message-ID: <10950.c223839348@nixpkgs.nixlore.dev>
In-Reply-To: <10950@nixpkgs.nixlore.dev>
References: <10950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10950#issuecomment-223839348
X-GitHub-Login: mirh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does `LIBGL_DEBUG=verbose steam` say[?](https://bbs.archlinux.org/viewtopic.php?id=193802#p1503924)
In my case it complains about

```
libGL: dlopen /usr/lib32/xorg/modules/dri/r600_dri.so failed (/home/user/.local/share/Steam/ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libstdc++.so.6: version `CXXABI_1.3.8' not found (required by /usr/lib32/xorg/modules/dri/r600_dri.so))
```

which basically resolves down to [this problem](http://stackoverflow.com/questions/23494103/version-cxxabi-1-3-8-not-found-required-by). Normally you would be able to override this kind of error with LD_LIBRARY_PATH variable as you say above, but steam.sh (line 702) overrides.. any previous override. So you are back to start. 

Editing the start script or deleting libs from steam folder seemed unorthodox. 
So (once taken into account of [another](https://manerosss.wordpress.com/2016/05/16/how-to-fix-steam-not-running-with-open-source-drivers-on-arch-linux/) error) I fixed it with `export LD_PRELOAD=/usr/lib32/libstdc++.so.6:/usr/lib32/libgpg-error.so.0`

p.s: adjust paths for Nix, should mine from Arch not compute :s
