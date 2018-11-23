From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-table-chinese: init at 1.8.2
Date: Fri, 23 Nov 2018 13:10:34 +0000
Message-ID: <50475.r177920758@nixpkgs.nixlore.dev>
In-Reply-To: <50475@nixpkgs.nixlore.dev>
References: <50475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50475#pullrequestreview-177920758
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I checked this with the following VM declaration:

``` nix
{
  vmtest = { pkgs, ... }: {
    services.xserver = {
      enable = true;
      desktopManager.gnome3.enable = true;
      desktopManager.xterm.enable = false;
    };
    users.extraUsers.vm = {
      isNormalUser= true;
      password = "vm";
    };
    virtualisation.memorySize = 2048;
    i18n.inputMethod.enabled = "ibus";
    i18n.inputMethod.ibus.engines = [ pkgs.ibus-engines.table-chinese ];
  };
}
```

Thanks for the addition!

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
