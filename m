From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Touchpad broken in mysterious ways on 20.03
Date: Wed, 22 Apr 2020 14:16:07 +0000
Message-ID: <85707.c617806216@nixpkgs.nixlore.dev>
In-Reply-To: <85707@nixpkgs.nixlore.dev>
References: <85707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85707#issuecomment-617806216
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's commit wayland-project/libinput@e7a9c07.

> commit e7a9c07ffe9009c370ba73494729713ee9a7a279 (HEAD, refs/bisect/bad)
> Author: Peter Hutterer <peter.hutterer@who-t.net>
> Date:   Wed Sep 4 15:09:13 2019 +1000
>
>     udev: parse the EVDEV_ABS properties for a potential fuzz setting
>
>     Where a fuzz is defined in the 60-evdev.hwdb, we rely on a udev builtin to
>     set the kernel device to that fuzz value. Unfortunately that happens after our
>     program is called with this order of events:
>     1. 60-evdev.rules calls IMPORT(builtin) for the hwdb which sets the EVDEV_ABS_*
>       properties. It also sets RUN{builtin}=keyboard but that's not invoked yet.
>     2. 90-libinput-fuzz-override.rules calls IMPORT{program} for our fuzz override
>       bits. That sets the kernel fuzz value to 0 and sets the LIBINPUT_FUZZ_*
>       propertie
>     3. The keyboard builtin is run once all the rules have been processed.
>
>     Our problem is that where the fuzz is set in a hwdb entry, the kernel fuzz is
>     still unset when we get to look at it, so we always end up with a fuzz of zero
>     for us and a nonzero kernel fuzz.
>
>     Work around this by checking the EVDEV_ABS property, extracting the fuzz from
>     there and re-printing that property without the fuzz. This way we ensure the
>     kernel remains at zero fuzz and we use the one from the hwdb instead.
>
>     Fixes #346
>
>    Signed-off-by: Peter Hutterer <peter.hutterer@who-t.net>
