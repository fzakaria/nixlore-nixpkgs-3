From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam icon is broken and huge with gnome-shell
Date: Tue, 09 Jun 2020 10:44:43 +0000
Message-ID: <87774.c641205941@nixpkgs.nixlore.dev>
In-Reply-To: <87774@nixpkgs.nixlore.dev>
References: <87774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87774#issuecomment-641205941
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I faced a similar issue with the steam icon in stalonetray, where the icon was displayed correctly, but way too big. I was able to fix it by specifying the "force_icons_size" kludge.

i.e. in home-manager:

``` nix
  services.stalonetray = {
    enable = true;
    config = {
      icon_size = 16;
      slot_size = 24;
      kludges = "force_icons_size";
    };
  };
```

Might be a problem of steam not providing a correct icon, rather than the tray program displaying it incorrectly?
