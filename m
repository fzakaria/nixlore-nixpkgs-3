From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Taffybar 1.0.0 broken in master
Date: Sat, 07 Apr 2018 15:24:41 +0000
Message-ID: <38531.c379477289@nixpkgs.nixlore.dev>
In-Reply-To: <38531@nixpkgs.nixlore.dev>
References: <38531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38531#issuecomment-379477289
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does someone has a solution using overlays ?
I am doing something like this (or variant of):
```
self: super:

let
  hlib = super.haskell.lib;
in
{
  haskellPackages = super.haskellPackages.override {
    overrides =  hpkgs: _hpkgs: {
      taffybar = hlib.dontHaddock (hlib.doJailbreak _hpkgs.taffybar);
      taffybar_1 =((hlib.overrideCabal _hpkgs.taffybar (drv: {
       libraryPkgconfigDepends = [ self.gtk3 ];
     })).overrideScope (self: super: {
       dbus = self.dbus_1_0_1;
     }));
    };
  };
}
```
I can't get over the gtk3+ error:
```
Setup: The pkg-config package 'gtk+-3.0' is required but it could not be
```
At the configuration step of the `gtk-traymanager`
```
