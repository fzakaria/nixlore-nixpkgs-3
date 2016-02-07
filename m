From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: Use absolute shared library paths
Date: Sun, 07 Feb 2016 14:46:40 +0000
Message-ID: <12558.c181026319@nixpkgs.nixlore.dev>
In-Reply-To: <12558@nixpkgs.nixlore.dev>
References: <12558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12558#issuecomment-181026319
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: Tested this against the following VM config and it seems to work fine, though I'm not a Gnome power user (or better: no Gnome user at all), so my tests probably aren't comprehensive enough:

``` nix
{
  services.xserver.enable = true;
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome3.enable = true;

  users.users.test = {
    password = "test";
    isNormalUser = true;
  };
}
```

Anything in particular I should test?
