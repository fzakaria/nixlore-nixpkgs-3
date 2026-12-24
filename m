From: "nektro" <nektro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: does not honor system theme preference anymore
Date: Thu, 24 Dec 2026 04:26:48 +0000
Message-ID: <524852.c8020449701@nixpkgs.nixlore.dev>
In-Reply-To: <524852@nixpkgs.nixlore.dev>
References: <524852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524852#issuecomment-8020449701
X-GitHub-Login: nektro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on 26.11.1731.4d32be5ef474, i only have one portal and still encounter this.

```nix
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [ xdg-desktop-portal-gtk ];
    config.common.default = [ "gtk" ];
  };
```

for me the menubar picks up the color preference but the rest of the app does not
