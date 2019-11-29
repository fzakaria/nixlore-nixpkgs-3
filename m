From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simple application with haskell and sdl2 segfaults
Date: Fri, 29 Nov 2019 16:56:51 +0000
Message-ID: <39965.c559844481@nixpkgs.nixlore.dev>
In-Reply-To: <39965@nixpkgs.nixlore.dev>
References: <39965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39965#issuecomment-559844481
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably should get all available drivers with `getRenderDriverInfo` and try to create the renderer by index, catching the possible exception, until one succeeds. In case of not properly installed drivers, that should always fall back to the software renderer.

Also the exception from `createRenderer` if an index is used, is usually more specific.

I got `glx not supported` and noticed, that I am unintentionally running the `vesa` xorg driver. Strangely enough that went away rebuilding my nixos configuration a few times with different settings, but ultimately turning back to the old configuration. Maybe some bitrot or some such.

One can also use (shameless self promotion): https://github.com/typetetris/sdl-try-drivers which simply tries all drivers.
