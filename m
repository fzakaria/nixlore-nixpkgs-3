From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: fcitx sogou pinyin
Date: Sun, 30 Dec 2018 20:49:37 +0000
Message-ID: <53085.c450585698@nixpkgs.nixlore.dev>
In-Reply-To: <53085@nixpkgs.nixlore.dev>
References: <53085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53085#issuecomment-450585698
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying this for a bit, see [here](https://github.com/NixOS/nixpkgs/compare/master...KiaraGrouwstra:sogou):

```bash
# build
nix-env -f $NIXPKGS -i fcitx-sogoupinyin
```

I've managed to get through the install phase, though from there I imagine this should be added thru Nix like any other fcitx engine. In my inexperience with loading local package, I tried that like this:

```nix
{ config, pkgs, ... }:

let
  _pkgs = import /home/kiara/Desktop/nixpkgs {
    config.allowUnfree = true;
  };
in
{

  i18n = {
    inputMethod = {
      enabled = "fcitx";
      fcitx.engines = [
        _pkgs.fcitx-engines.sogoupinyin
      ];
    };
  };

}
```

Unfortunately, that didn't work, erroring with:
> error: The option value `i18n.inputMethod.fcitx.engines.[definition 1-entry 4]' in `/etc/nixos/profiles/os/kiara.nix' is not of type `package'.
