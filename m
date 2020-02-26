From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/knot-resolver: extraFeatures depends on listenDoH, awkward to workaround
Date: Wed, 26 Feb 2020 14:00:06 +0000
Message-ID: <81109.c591439848@nixpkgs.nixlore.dev>
In-Reply-To: <81109@nixpkgs.nixlore.dev>
References: <81109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81109#issuecomment-591439848
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:thinking: what configuration API would be best?

Off the top of my head, I might choose your second bullet, i.e. adding `services.kresd.package` that defaults to the current state:
```nix
pkgs.knot-resolver.override { extraFeatures = cfg.listenDoH != []; }
```
The `.package` options seem pretty standard in NixOS config.  But I see no real problem in any of the three approaches you posted.
