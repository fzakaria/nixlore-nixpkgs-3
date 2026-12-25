From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gnustep (unar)
Date: Fri, 25 Dec 2026 23:35:42 +0000
Message-ID: <607207.c8079167053@nixpkgs.nixlore.dev>
In-Reply-To: <607207@nixpkgs.nixlore.dev>
References: <607207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607207#issuecomment-8079167053
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225233542.rKoUwusz5VHSEYfj6nEHhyR_gHyTQ3q9A6okd7YTA00@z>

You can wait until it's merged into nixos-unstable, check here https://nixpk.gs/pr-tracker.html?pr=607236, or apply the changes locally (untested module but should work)

```nix
{ pkgs, ... }: {
  nixpkgs.overlays = [(final: prev: {
    gnustep-base = prev.gnustep-base.overrideAttrs (self: {
      patches = self.patches or [] ++ [
        # https://github.com/gnustep/libs-base/issues/589
        (pkgs.fetchpatch {
          url = "https://github.com/gnustep/libs-base/commit/bace6f54fd5fb882cb3adc79c87cc82d5c6d9c70.patch";
          hash = "sha256-+dYOpMulyB2A4O2yILrE0EhrerEmhmN1jY4xwgdxcYo=";
        })
        # https://github.com/gnustep/libs-base/issues/809
        (pkgs.fetchpatch {
          url = "https://github.com/gnustep/libs-base/commit/4a61eee44f537e5f83f68d447c29a6e5b6e40fdc.patch";
          hash = "sha256-f3v4JxHnUnIoyfecXx4B051OKyWXLLpHrUZbP9N4WYI=";
        })
      ];
    });
  })];
}
```
