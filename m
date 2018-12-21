From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: 1.14.0.5470 -> 1.14.1.5488
Date: Fri, 21 Dec 2018 00:41:42 +0000
Message-ID: <52600.c449188958@nixpkgs.nixlore.dev>
In-Reply-To: <52600@nixpkgs.nixlore.dev>
References: <52600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52600#issuecomment-449188958
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As reference, this can be used to override the version, useful for plex pass users since we can't include those versions in nixpkgs.

```nix
{ config, ... }:
{
  nixpkgs.overlays = [
    (self: super: {
      plex = super.plex.overrideAttrs (drv: {
        name = "plex-1.14.1.5488";
        src = super.fetchurl {
          url = "https://downloads.plex.tv/plex-media-server/1.14.1.5488-cc260c476/plexmediaserver-1.14.1.5488-cc260c476.x86_64.rpm";
          sha256 = "8ee806f35ccedcecd0cab028bbe1f7e2ac7de24292b715978d3165c4712f5c40";
        };
      });
    })
  ];
}
```
