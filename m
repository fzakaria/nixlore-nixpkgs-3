From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home-assistant doesn't build on unstable
Date: Mon, 11 Feb 2019 23:17:41 +0000
Message-ID: <55527.c462534182@nixpkgs.nixlore.dev>
In-Reply-To: <55527@nixpkgs.nixlore.dev>
References: <55527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55527#issuecomment-462534182
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I think the problem is that `python` is different from the python the `home-assistant` package is using. It's even a different version (3.6 vs 3.7).~
Try the following:
```
package = unstable.home-assistant.override {
  extraPackages = ps: let
    aiolifx = ps.callPackage ./hass/lifx/aiolifx/default.nix { };
    aiolifx_effects = ps.callPackage ./hass/lifx/aiolifx_effects/default.nix {
      inherit aiolifx;
    };
  in with ps; [
    xmltodict
    distro
    aiolifx_effects
  ];
};
```
EDIT: It's not. I should have looked closely and you're using the unstable python version.
