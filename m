From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keybase,kbfs,keybase-gui: 5.3.1 -> 5.4.2
Date: Fri, 01 May 2020 21:10:43 +0000
Message-ID: <86185.c622569871@nixpkgs.nixlore.dev>
In-Reply-To: <86185@nixpkgs.nixlore.dev>
References: <86185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86185#issuecomment-622569871
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs I switched to base32 for the hash. I think this PR is ready. I've been using this version of Keybase for 5 days using an overlay:

```nix
{ config, ... }:
{
  nixpkgs.overlays = [
    (self: super: let
      url = https://github.com/NixOS/nixpkgs/archive/3d067a7539860593cf60785e09d270c3c66c721f.tar.gz;
      unstable = import (fetchTarball url) { config = config.nixpkgs.config; };
    in {
      keybase = unstable.keybase;
      keybase-gui = unstable.keybase-gui;
      kbfs = unstable.kbfs;
    })
  ];
}
```
