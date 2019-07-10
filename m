From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam-run/steam-run-native can't be overriden
Date: Wed, 10 Jul 2019 03:43:12 +0000
Message-ID: <53259.c509895297@nixpkgs.nixlore.dev>
In-Reply-To: <53259@nixpkgs.nixlore.dev>
References: <53259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53259#issuecomment-509895297
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada Hello. I figured this out. "steam-run" as attribute name is only reference to "steam.run", which is part of "steam.meta". The "steam.run" actually physically writes the script with name "steam-run" on the filesystem, so you can use it this way:

```
{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    (steam.override {
      withPrimus = true;
      extraPkgs = pkgs: [
        bumblebee
        glxinfo
      ];
    }).run
  ];
}
```
Note the ".run".

Also see, I updated the [Wiki](https://nixos.wiki/wiki/Steam).
