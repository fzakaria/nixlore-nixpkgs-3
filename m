From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Taffybar 1.0.0 broken in master
Date: Fri, 06 Apr 2018 23:43:56 +0000
Message-ID: <38531.c379412495@nixpkgs.nixlore.dev>
In-Reply-To: <38531@nixpkgs.nixlore.dev>
References: <38531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38531#issuecomment-379412495
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do something like

```nix
  taffybar = ((overrideCabal super.taffybar (drv: {
    libraryPkgconfigDepends = [ pkgs.gtk3 ];
  })).overrideScope (self: super: {
    dbus = self.dbus_1_0_1;
  }));
```

in `pkgs/development/haskell-modules/configuration-common.nix`. Maybe keep the `doJailbreak`.

It would be also nice to open an issue upstream so they could fix the package on Hackage.
