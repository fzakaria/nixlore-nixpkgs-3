From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xfce: "Don't show this message again" not working
Date: Wed, 27 Dec 2017 15:52:23 +0000
Message-ID: <32894.c354133093@nixpkgs.nixlore.dev>
In-Reply-To: <32894@nixpkgs.nixlore.dev>
References: <32894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32894#issuecomment-354133093
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't reproduce this with other applets. On a general note, I would also suggest to use connman, I find that it works much better than NetworkManager:

```
{ pkgs, ... }:

{
  networking = {
    connman.enable = true;
    wireless = {
      enable = true;
      # Workaround for https://github.com/NixOS/nixpkgs/issues/23196
      networks.dummy.psk = "dummy123";
    };
  };

  environment.systemPackages = with pkgs; [
    connman-gtk
    gnome3.dconf
  ];
}
```
