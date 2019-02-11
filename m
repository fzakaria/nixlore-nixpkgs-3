From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home-assistant doesn't build on unstable
Date: Mon, 11 Feb 2019 23:29:37 +0000
Message-ID: <55527.c462538064@nixpkgs.nixlore.dev>
In-Reply-To: <55527@nixpkgs.nixlore.dev>
References: <55527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55527#issuecomment-462538064
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the best way to do this is
```
package = unstable.home-assistant.override {
  packageOverrides = self: super: {
    aiolifx = self.callPackage ./hass/lifx/aiolifx/default.nix { };
    aiolifx_effects = self.callPackage ./hass/lifx/aiolifx_effects/default.nix { };
  };
  extraPackages = ps: with ps; [
    xmltodict
    distro
    aiolifx_effects
  ];
};
```
Since
```
nix-build -I nixpks=https://github.com/NixOS/nixpkgs/archive/ffc604e5579.tar.gz -E "with import <nixpkgs> {}; home-assistant.override { extraPackages = ps: with ps; [ distro xmltodict ]; }"
```
builds just fine, the only thing I can recommend doing is setting `autoExtraComponents = false` and removing the `extraPackages` one by one to nail down which dependency is causing the build failure.
