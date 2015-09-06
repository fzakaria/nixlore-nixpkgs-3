From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can no longer use ibus-anthy
Date: Sun, 06 Sep 2015 10:14:40 +0000
Message-ID: <9676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9676
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that the ibus-anthy package has been updated recently (though just for a change of version). It seems to have coïncided with it not appearing to be available in IBus.

I'm not running GNOME, and have the following in /etc/nixos/configuration.nix:

``` nix
programs.ibus = {
  enable = true;
  plugins = [
    pkgs.ibus-anthy
    #pkgs.ibus-hangul
    pkgs.ibus-table
    pkgs.ibus-table-others
  ];
};
```

ibus-table and ibus-table-others were packaged by me and never did work. IBus runs perfectly fine, but just with no useful input methods.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9676
