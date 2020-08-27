From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Thu, 27 Aug 2020 11:13:36 +0000
Message-ID: <79370.c681883717@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-681883717
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know a thing about decompiling dt overlays and manually inserting such parameters. Do you think it'd be possible to add another option to the `overlays` submodule that will do what you described? You have contributed a lot already so I hope this is not too much to ask.

I'm not sure if it's even viable way to do it since `dtbo` files are products built for specific kernel version (and the ones that are part of `raspberrypi/linux` aren't compatible with mainline). 

I think it would be better to find the `dts` (device tree overlay source file) used to produce the `dtbo` and just template that. We might want to maintain such (upstream compatible) overlays (for example based on https://github.com/afaerber/dt-overlays) as part of `nixos-hardware`.

Preferably I would keep that as a future feature (when we figure it out) as I too would like this to land for 20.09.
