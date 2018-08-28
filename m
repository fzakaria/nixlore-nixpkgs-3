From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Plex: 1.13.5.5291 -> 1.13.6.5339
Date: Tue, 28 Aug 2018 19:13:43 +0000
Message-ID: <45701.c416706831@nixpkgs.nixlore.dev>
In-Reply-To: <45701@nixpkgs.nixlore.dev>
References: <45701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45701#issuecomment-416706831
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have something like this in my configuration.nix to use a custom version instead of the default.

```nix
{ config, lib, pkgs, ... }:
{
  nixpkgs.overlays = [ 
    (self: super: 
    {
      plex = super.plex.overrideAttrs (drv: rec { 
        name = "plex-${version}";
        version = "0.0.0";
        src = super.fetchurl { 
          url = "https://downloads.plex.tv/plex-media-server/${version}.0000-000000000/plexmediaserver-0.0.0.0000-000000000.x86_64.rpm";
          sha256 = "0000000000000000000000000000000000000000000000000000";
        };
      });
    })
  ];
}
```
