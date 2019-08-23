From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Certain paths don't link if multi outputs are used
Date: Fri, 23 Aug 2019 14:53:29 +0000
Message-ID: <65325.c524345947@nixpkgs.nixlore.dev>
In-Reply-To: <65325@nixpkgs.nixlore.dev>
References: <65325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65325#issuecomment-524345947
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW the same issue goes with `ncurses`' `dev` output which provides the executable `infocmp` (I needed it for a script of mine) - installing `nixpkgs.ncurses.dev` doesn't make this executable available in `~/.nix-profile/bin/`. I've applied the following overlay:

```
self: super:

{
  ncurses = super.ncurses.overrideAttrs (oldAttrs: rec {
    meta = oldAttrs.meta // {
      outputsToInstall = oldAttrs.outputs;
    };
  });
}
```

Almost identical to the overlay suggested by @lilyball in the [discourse thread](https://discourse.nixos.org/t/cant-find-a-way-to-install-gnumake-info-files-to-user-environment/3534/11).
