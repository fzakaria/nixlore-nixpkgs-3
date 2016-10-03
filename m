From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: replace XKB_BINDIR with compile time option
Date: Mon, 03 Oct 2016 14:24:38 +0000
Message-ID: <19196.c251119478@nixpkgs.nixlore.dev>
In-Reply-To: <19196@nixpkgs.nixlore.dev>
References: <19196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19196#issuecomment-251119478
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra yes that may also be a problem. I'm still testing everything.
We also pass in extra flags to the xserver from our displaymanager module that are problematic (`services.xserver.displayManager.xserverArgs` -> `GDM_X_SERVER`). I have a patch for the gdm session launcher that passes this environment variable. It's still needed for the `xkbdir` and `config` parameters.
If this PR is accepted I am going to investigate further.

I guess the `XORG_DRI_DRIVER_PATH` could also be patched into the xserver since it's static @ `/run/opengl-driver/lib/dri` anyways.

We do set it to `${mesa}/lib/dri` in our wrapper for `Xvfb`, but I don't yet understand why this is an exception.

I'm always thankful for helping input :wink: 

Right now gdm 3.22 starts successfully with this PR and the mentioned patch to pass through GDM_X_SERVER.
So we could finally update gdm (it's currently stuck at 3.14 :confused:) and what's even more exciting, this setup runs x without root rights.
I'll cleanup and rewrite my history and update the gnome PR with the new state.
