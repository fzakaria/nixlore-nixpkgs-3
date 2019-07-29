From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird segfaults on NixOS
Date: Mon, 29 Jul 2019 18:11:08 +0000
Message-ID: <65563.c516102488@nixpkgs.nixlore.dev>
In-Reply-To: <65563@nixpkgs.nixlore.dev>
References: <65563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65563#issuecomment-516102488
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had similar problem recently and looks like it is caused by changes introduced in
https://github.com/NixOS/nixpkgs/commit/d734750608841852b121446bb7791cc4e224c257#diff-857277ef9cb10083de0170c682ae6fe7

Now `xdg.portal.enable` is enabled automatically if there is `services.xserver.enable` in system config, `xdg.portal.enable = true`  in turn sets environment variable `GTK_USE_PORTAL=1`.

And this environment variable causes thunderbird to crash on start:
https://bugs.launchpad.net/ubuntu/+source/thunderbird/+bug/1813471

According to comments in https://bugs.launchpad.net/ubuntu/+source/thunderbird/+bug/1813471/comments/4 this bug is fixed in Thunberbird 68 but it is still in beta at the moment.

As a temporary workaround one could disable xdg-desktop-portal completely using
`xdg.portal.enable = false` in config. Or if this functionality needed elsewhere then one could create custom script that clears this variable before launching thunderbird.
