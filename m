From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird fontforge dependency in NixOS headless image
Date: Fri, 12 Jun 2015 09:33:17 +0000
Message-ID: <8301.c111429118@nixpkgs.nixlore.dev>
In-Reply-To: <8301@nixpkgs.nixlore.dev>
References: <8301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8301#issuecomment-111429118
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a headless image, you will probably want to include `nixpkgs/nixos/modules/profiles/minimal.nix` in your config, or set `environment.noXlibs = true`.

Not enabling the X server does not disable fonts (because you may still want to run X11 apps via ssh).
