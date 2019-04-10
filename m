From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm can't start a GNOME wayland session
Date: Wed, 10 Apr 2019 02:29:41 +0000
Message-ID: <56342.c481509259@nixpkgs.nixlore.dev>
In-Reply-To: <56342@nixpkgs.nixlore.dev>
References: <56342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56342#issuecomment-481509259
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, there's some behind the scenes stuff being done depending on where the desktop files reside (ie. `wayland-sesisons/` vs. `xsessions/`)

> GDM still runs the X session for both in NixOS

Works here. `nixos-18.09` doesn't have gnome wayland support, that might be what you're seeing. Otherwise    I would double check that `services.xserver.displayManager.gdm.wayland` is `true` (should be by default). There might be some hardware thing too (eg. nvidia card with the proprietary drivers, don't think we support that yet).
