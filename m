From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa_drivers_glvnd: init
Date: Mon, 29 Jan 2018 17:48:19 +0000
Message-ID: <34282.c361327364@nixpkgs.nixlore.dev>
In-Reply-To: <34282@nixpkgs.nixlore.dev>
References: <34282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34282#issuecomment-361327364
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm definitely interested in replacing direct mesa references everywhere. With that in mind I started testing this. 

I've applied this patch and done the full rebuild of a Plasma 5 desktop:

* (merge) https://github.com/coreyoconnor/nixpkgs/commit/1971460cebeaf99727182d727c656b52badc9dd3
* (xserver and gl config for desktop) https://github.com/coreyoconnor/nix_configs/blob/master/computers/grr/configuration.nix#L100

xserver starts, and reports the expected GLX, but Plasma 5 does not:

~~~
Jan 29 09:39:09 grr xsession[29061]: Could not initialize GLX
Jan 29 09:39:09 grr xsession[29061]: CreateNotify: 12582915
Jan 29 09:39:09 grr xsession[29061]: libGL error: unable to load driver: swrast_dri.so
Jan 29 09:39:09 grr xsession[29061]: libGL error: failed to load driver: swrast
~~~

I think I've seen that error before but can't recall what the fix was. That said, the Plasma 5 desktop was working (with HW opengl) prior to this patch and enable of GLVND.

Note this config does not use primus.

Checking the `/var/run/opengl-driver/lib` directory: NVidia libs are present but no libGL.so.
