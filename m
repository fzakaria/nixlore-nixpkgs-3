From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmonad: make a wrapper
Date: Fri, 28 Nov 2014 00:27:08 +0000
Message-ID: <5025.c64839701@nixpkgs.nixlore.dev>
In-Reply-To: <5025@nixpkgs.nixlore.dev>
References: <5025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5025#issuecomment-64839701
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a wrapper, and takes backwards-compatible approach for now. `enableContribAndExtras` seems redundant in my opinion and can be removed. We can remove `packages`, too, but then user would need to have something like this in his config:

```
      haskellPackages = haskellPackages.override {
        extension = self: super: {
          xmonad-with-packages = super.xmonad-with-packages.override {
            packages = self: [ self.xmonadContrib self.xmonadExtras self.dbus self.h-booru ];
          };
        };
      };
```

, which is not very nice, in my opinion.

The only reason I've done a patch to ghcWithPackages is to have a version number for a wrapper. Better approaches, anyone?
