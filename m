From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chroot-user: rewrite in C, drop CHROOTENV_EXTRA_BINDS
Date: Sat, 04 Nov 2017 09:00:57 +0000
Message-ID: <31182.c341882191@nixpkgs.nixlore.dev>
In-Reply-To: <31182@nixpkgs.nixlore.dev>
References: <31182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31182#issuecomment-341882191
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, thank you for this rewrite! I have been delaying this for too much time ;)

We can indeed just bind-mount everything to `/`, good idea. Actually I planned to do something similar (link everything from `/host`) and also blacklist instead of whitelisting environment variables. This way we would be even closer to the surrounding environment (given that our aim is not isolation but providing FHS-compliant packages installed).

About `CHROOTENV_EXTRA_BINDS` -- if we move to this direction it could be OK to drop it but I'm not sure if there are not any clever usages of that in the wild (given that one can add arbitrary bind-mounts). Let's see what @bjornfor has to say on that.

On `/etc/ld-nix.so.cache` -- this won't actually help because one still needs `LD_LIBRARY_PATH` for things like `/run/opengl-driver`. I tried to add `NIX_LD_LIBRARY_PATH` some time ago but `ld.so`'s codebase is awful and I lost my motivation along the way. I have even mentioned problems with `LD_LIBRARY_PATH` during NixCon but not sure how to tackle that yet.
